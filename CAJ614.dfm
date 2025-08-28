object fOperaCaja: TfOperaCaja
  Left = 260
  Top = 208
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Operaciones en Caja'
  ClientHeight = 219
  ClientWidth = 407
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
  PixelsPerInch = 96
  TextHeight = 13
  object grpRepDes: TGroupBox
    Left = 1
    Top = 0
    Width = 405
    Height = 216
    Color = 10207162
    ParentColor = False
    TabOrder = 0
    object TLabel
      Left = 7
      Top = 60
      Width = 93
      Height = 15
      Caption = 'Forma Desembolso'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object TLabel
      Left = 11
      Top = 14
      Width = 82
      Height = 15
      Caption = 'Fecha De Inicio'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object TLabel
      Left = 137
      Top = 14
      Width = 66
      Height = 15
      Caption = 'Fecha De Fin'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object TLabel
      Left = 8
      Top = 117
      Width = 119
      Height = 15
      Caption = 'Origen de Operaciones'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      ParentFont = False
    end
    object dbgReporte: TwwDBGrid
      Left = 122
      Top = 184
      Width = 49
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
      TabOrder = 11
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      TitleLines = 3
      TitleButtons = True
      PaintOptions.BackgroundDrawStyle = bdsCenter
    end
    object Panel1: TPanel
      Left = 59
      Top = 75
      Width = 334
      Height = 30
      Caption = 'Panel1'
      Color = 13165023
      Enabled = False
      TabOrder = 0
      object EdtTipDes: TEdit
        Left = 3
        Top = 2
        Width = 326
        Height = 24
        Color = 13165023
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object BitPrint: TBitBtn
      Left = 203
      Top = 179
      Width = 83
      Height = 26
      Caption = 'Imprimir'
      TabOrder = 1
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
    object BitSalir: TBitBtn
      Left = 309
      Top = 178
      Width = 83
      Height = 28
      Caption = '&Salir'
      TabOrder = 2
      OnClick = BitSalirClick
      Kind = bkClose
    end
    object dtpkInicio: TwwDBDateTimePicker
      Left = 9
      Top = 30
      Width = 112
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 3
    end
    object dtpkFin: TwwDBDateTimePicker
      Left = 136
      Top = 30
      Width = 112
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 4
    end
    object rdgSeleccion: TRadioGroup
      Left = 256
      Top = 8
      Width = 137
      Height = 65
      Caption = 'Selecione Opci'#243'n'
      Items.Strings = (
        'Nominal'
        'Por Cajero')
      TabOrder = 5
      OnClick = rdgSeleccionClick
    end
    object chkOriOpe: TCheckBox
      Left = 248
      Top = 112
      Width = 145
      Height = 17
      Caption = 'Origen De Operaciones'
      TabOrder = 6
      OnClick = chkOriOpeClick
    end
    object DBLkOfiDes: TwwDBLookupCombo
      Left = 8
      Top = 136
      Width = 48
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
      TabOrder = 7
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLkOfiDesChange
    end
    object Panel2: TPanel
      Left = 59
      Top = 132
      Width = 334
      Height = 30
      Caption = 'Panel1'
      Color = 13165023
      Enabled = False
      TabOrder = 8
      object EdtOfiDes: TEdit
        Left = 3
        Top = 2
        Width = 326
        Height = 24
        Color = 13165023
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object Panel3: TPanel
      Left = 5
      Top = 74
      Width = 54
      Height = 31
      Enabled = False
      TabOrder = 9
      object DBLkuCTipDes: TwwDBLookupCombo
        Left = 4
        Top = 4
        Width = 48
        Height = 24
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'TIPDESEID'#9'2'#9'Codigo'#9'F'
          'TIPDESEABR'#9'30'#9'Descripci'#243'n'#9'F')
        LookupTable = DM1.cdsTipDesem
        LookupField = 'TIPDESEID'
        Options = [loColLines, loRowLines]
        ParentFont = False
        TabOrder = 0
        AutoDropDown = False
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = DBLkuCTipDesChange
      end
    end
    object BitExporta: TBitBtn
      Left = 110
      Top = 179
      Width = 83
      Height = 27
      Caption = 'Exportar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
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
  end
  object ppRepCtrCaj: TppReport
    AutoStop = False
    DataPipeline = ppDBDatos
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
      'C:\Documents and Settings\Administrador.DERRAMA\Escritorio\RepoC' +
      'art\vvv.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 8
    Top = 112
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBDatos'
    object ppHeaderBand5: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 32279
      mmPrintPosition = 0
      object ppLblTitulo1: TppLabel
        UserName = 'LblTitulo1'
        AutoSize = False
        Caption = 'LblTitulo'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 12
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5027
        mmLeft = 2117
        mmTop = 17198
        mmWidth = 198702
        BandType = 0
      end
      object ppLblFrmDes1: TppLabel
        UserName = 'LblFrmDes1'
        AutoSize = False
        Caption = 'LblFrmDes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 35454
        mmTop = 23548
        mmWidth = 129911
        BandType = 0
      end
      object ppLabel141: TppLabel
        UserName = 'Label141'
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
      object ppLabel142: TppLabel
        UserName = 'Label142'
        Caption = 'Sistema De Creditos y Cobranzas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 0
        mmTop = 4498
        mmWidth = 43656
        BandType = 0
      end
      object ppLabel143: TppLabel
        UserName = 'Label143'
        Caption = 'Fecha   :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel144: TppLabel
        UserName = 'Label144'
        Caption = 'Hora     :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel145: TppLabel
        UserName = 'Label145'
        Caption = 'Pag      :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 11113
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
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
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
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
      object ppSystemVariable4: TppSystemVariable
        UserName = 'SystemVariable4'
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
      object ppLabel146: TppLabel
        UserName = 'Label146'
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
      object ppLabel147: TppLabel
        UserName = 'Label147'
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
      object ppLabel148: TppLabel
        UserName = 'Label102'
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
    object ppDetailBand5: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 3704
      mmPrintPosition = 0
      object ppDBText64: TppDBText
        UserName = 'DBText64'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 6
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 2836
        mmLeft = 4498
        mmTop = 264
        mmWidth = 16140
        BandType = 4
      end
      object ppDBText68: TppDBText
        UserName = 'DBText68'
        DataField = 'ASOAPENOM'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3175
        mmLeft = 21431
        mmTop = 264
        mmWidth = 39688
        BandType = 4
      end
      object ppDBText69: TppDBText
        UserName = 'DBText69'
        DataField = 'CREDITO'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 6
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 2836
        mmLeft = 61648
        mmTop = 264
        mmWidth = 12965
        BandType = 4
      end
      object ppDBText70: TppDBText
        UserName = 'DBText70'
        DataField = 'CREMTOOTOR'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 75142
        mmTop = 264
        mmWidth = 15081
        BandType = 4
      end
      object ppDBText71: TppDBText
        UserName = 'DBText701'
        DataField = 'CREMTONABO'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3439
        mmLeft = 91017
        mmTop = 264
        mmWidth = 15080
        BandType = 4
      end
      object ppDBText72: TppDBText
        UserName = 'DBText702'
        DataField = 'CREMTOGIR'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 121179
        mmTop = 264
        mmWidth = 15080
        BandType = 4
      end
      object ppDBText73: TppDBText
        UserName = 'DBText73'
        DataField = 'USEID'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 6
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 2836
        mmLeft = 0
        mmTop = 265
        mmWidth = 3704
        BandType = 4
      end
      object ppDBText74: TppDBText
        UserName = 'DBText74'
        DataField = 'COMCAJ'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3175
        mmLeft = 157163
        mmTop = 264
        mmWidth = 12171
        BandType = 4
      end
      object ppDBText75: TppDBText
        UserName = 'DBText75'
        DataField = 'FECCAJ'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3175
        mmLeft = 170392
        mmTop = 264
        mmWidth = 14817
        BandType = 4
      end
      object ppDBText76: TppDBText
        UserName = 'DBText76'
        DataField = 'USRCAJ'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 6
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 2836
        mmLeft = 186267
        mmTop = 264
        mmWidth = 12700
        BandType = 4
      end
      object ppShape3: TppShape
        UserName = 'Shape3'
        Pen.Style = psDot
        mmHeight = 2910
        mmLeft = 156104
        mmTop = 0
        mmWidth = 265
        BandType = 4
      end
      object ppDBText77: TppDBText
        UserName = 'DBText77'
        DataField = 'USUARIO'
        DataPipeline = ppDBDatos
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 6
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 2836
        mmLeft = 107421
        mmTop = 529
        mmWidth = 13229
        BandType = 4
      end
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        DataField = 'PAGADO'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 138642
        mmTop = 264
        mmWidth = 15080
        BandType = 4
      end
    end
    object ppSummaryBand4: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 24871
      mmPrintPosition = 0
      object ppLine26: TppLine
        UserName = 'Line26'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1852
        mmLeft = 0
        mmTop = 0
        mmWidth = 200025
        BandType = 7
      end
      object ppLabel126: TppLabel
        UserName = 'Label126'
        AutoSize = False
        Caption = 'Total General'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 26194
        mmTop = 1323
        mmWidth = 38629
        BandType = 7
      end
      object ppLabel127: TppLabel
        UserName = 'Label127'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 65881
        mmTop = 1323
        mmWidth = 2910
        BandType = 7
      end
      object ppLine28: TppLine
        UserName = 'Line28'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1588
        mmLeft = 0
        mmTop = 23283
        mmWidth = 200025
        BandType = 7
      end
      object ppLabel137: TppLabel
        UserName = 'Label137'
        AutoSize = False
        Caption = 'Nro. Prest. Otorgados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 25929
        mmTop = 18521
        mmWidth = 38629
        BandType = 7
      end
      object ppLabel138: TppLabel
        UserName = 'Label138'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 65881
        mmTop = 18521
        mmWidth = 2910
        BandType = 7
      end
      object ppDBCalc82: TppDBCalc
        UserName = 'DBCalc802'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DBCalcType = dcCount
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 82286
        mmTop = 18521
        mmWidth = 17198
        BandType = 7
      end
      object ppLabel139: TppLabel
        UserName = 'Label139'
        AutoSize = False
        Caption = 'Nro. Prest. Desembolsados'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 106098
        mmTop = 18521
        mmWidth = 38629
        BandType = 7
      end
      object ppLabel140: TppLabel
        UserName = 'Label140'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 146050
        mmTop = 18521
        mmWidth = 2910
        BandType = 7
      end
      object ppDBCalc83: TppDBCalc
        UserName = 'DBCalc83'
        DataField = 'DESEMB'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,##0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 152665
        mmTop = 18521
        mmWidth = 17198
        BandType = 7
      end
      object ppDBCalc1: TppDBCalc
        UserName = 'DBCalc1'
        DataField = 'CREMTOOTOR'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 112713
        mmTop = 794
        mmWidth = 31485
        BandType = 7
      end
      object ppDBCalc7: TppDBCalc
        UserName = 'DBCalc7'
        DataField = 'CREMTONABO'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3704
        mmLeft = 112713
        mmTop = 4498
        mmWidth = 31485
        BandType = 7
      end
      object ppDBCalc8: TppDBCalc
        UserName = 'DBCalc8'
        DataField = 'CREMTOGIR'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 112713
        mmTop = 8467
        mmWidth = 31485
        BandType = 7
      end
      object ppDBCalc9: TppDBCalc
        UserName = 'DBCalc9'
        DataField = 'PAGADO'
        DataPipeline = ppDBDatos
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDatos'
        mmHeight = 3440
        mmLeft = 112713
        mmTop = 12171
        mmWidth = 31485
        BandType = 7
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        AutoSize = False
        Caption = 'Otorgado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 83344
        mmTop = 794
        mmWidth = 22754
        BandType = 7
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        AutoSize = False
        Caption = 'Descontado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 83344
        mmTop = 4763
        mmWidth = 22754
        BandType = 7
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        AutoSize = False
        Caption = 'Por Desembolsar'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 83344
        mmTop = 8467
        mmWidth = 22754
        BandType = 7
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Caption = 'Desembolsado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 83344
        mmTop = 12171
        mmWidth = 22754
        BandType = 7
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 107421
        mmTop = 12171
        mmWidth = 2910
        BandType = 7
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 107421
        mmTop = 8467
        mmWidth = 2910
        BandType = 7
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 107421
        mmTop = 4763
        mmWidth = 2910
        BandType = 7
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 107421
        mmTop = 1058
        mmWidth = 2910
        BandType = 7
      end
    end
    object ppGroup13: TppGroup
      BreakName = 'CREFOTORG'
      DataPipeline = ppDBDatos
      OutlineSettings.CreateNode = True
      NewPage = True
      UserName = 'Group13'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBDatos'
      object ppGroupHeaderBand13: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 11113
        mmPrintPosition = 0
        object ppDBText67: TppDBText
          UserName = 'DBText67'
          DataField = 'CREFOTORG'
          DataPipeline = ppDBDatos
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 4233
          mmLeft = 28840
          mmTop = 6879
          mmWidth = 23548
          BandType = 3
          GroupNo = 0
        end
        object ppLabel104: TppLabel
          UserName = 'Label104'
          Caption = 'Dia  '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 0
          mmTop = 6615
          mmWidth = 10583
          BandType = 3
          GroupNo = 0
        end
        object ppLabel105: TppLabel
          UserName = 'Label105'
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 24448
          mmTop = 6615
          mmWidth = 2117
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand13: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 12171
        mmPrintPosition = 0
        object ppLine25: TppLine
          UserName = 'Line25'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1852
          mmLeft = 0
          mmTop = 265
          mmWidth = 200290
          BandType = 5
          GroupNo = 0
        end
        object ppLabel124: TppLabel
          UserName = 'Label124'
          AutoSize = False
          Caption = 'Total Por Dia'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 25929
          mmTop = 1323
          mmWidth = 38629
          BandType = 5
          GroupNo = 0
        end
        object ppLabel125: TppLabel
          UserName = 'Label125'
          AutoSize = False
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 3440
          mmLeft = 65881
          mmTop = 1323
          mmWidth = 2910
          BandType = 5
          GroupNo = 0
        end
        object ppLabel133: TppLabel
          UserName = 'Label133'
          AutoSize = False
          Caption = 'Nro. Prest. Otorgados'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 25929
          mmTop = 5556
          mmWidth = 38629
          BandType = 5
          GroupNo = 0
        end
        object ppLabel134: TppLabel
          UserName = 'Label134'
          AutoSize = False
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 3440
          mmLeft = 65881
          mmTop = 5556
          mmWidth = 2910
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc80: TppDBCalc
          UserName = 'DBCalc80'
          DataField = 'ASOCODMOD'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,##0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DBCalcType = dcCount
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 82286
          mmTop = 5556
          mmWidth = 17198
          BandType = 5
          GroupNo = 0
        end
        object ppLabel135: TppLabel
          UserName = 'Label135'
          AutoSize = False
          Caption = 'Nro. Prest. Desembolsados'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 106098
          mmTop = 5556
          mmWidth = 38629
          BandType = 5
          GroupNo = 0
        end
        object ppLabel136: TppLabel
          UserName = 'Label136'
          AutoSize = False
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 3440
          mmLeft = 146050
          mmTop = 5556
          mmWidth = 2910
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc81: TppDBCalc
          UserName = 'DBCalc801'
          DataField = 'DESEMB'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,##0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 152665
          mmTop = 5556
          mmWidth = 17198
          BandType = 5
          GroupNo = 0
        end
        object ppLine30: TppLine
          UserName = 'Line30'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1852
          mmLeft = 0
          mmTop = 10319
          mmWidth = 200290
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc2: TppDBCalc
          UserName = 'DBCalc2'
          DataField = 'CREMTOOTOR'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 71702
          mmTop = 1323
          mmWidth = 18256
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc4: TppDBCalc
          UserName = 'DBCalc4'
          DataField = 'CREMTONABO'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 90752
          mmTop = 1323
          mmWidth = 15081
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc5: TppDBCalc
          UserName = 'DBCalc5'
          DataField = 'CREMTOGIR'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 116417
          mmTop = 1323
          mmWidth = 19844
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc6: TppDBCalc
          UserName = 'DBCalc6'
          DataField = 'PAGADO'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup13
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 137054
          mmTop = 1323
          mmWidth = 16669
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppGroup14: TppGroup
      BreakName = 'OFDESID'
      DataPipeline = ppDBDatos
      OutlineSettings.CreateNode = True
      NewPage = True
      UserName = 'Group14'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBDatos'
      object ppGroupHeaderBand14: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 16669
        mmPrintPosition = 0
        object ppDBText66: TppDBText
          UserName = 'DBText66'
          DataField = 'OFDESNOM'
          DataPipeline = ppDBDatos
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 4233
          mmLeft = 38629
          mmTop = 529
          mmWidth = 53446
          BandType = 3
          GroupNo = 1
        end
        object ppDBText65: TppDBText
          UserName = 'DBText65'
          DataField = 'OFDESID'
          DataPipeline = ppDBDatos
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 4233
          mmLeft = 28310
          mmTop = 529
          mmWidth = 5292
          BandType = 3
          GroupNo = 1
        end
        object ppLabel106: TppLabel
          UserName = 'Label106'
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 24448
          mmTop = 529
          mmWidth = 2117
          BandType = 3
          GroupNo = 1
        end
        object ppLabel107: TppLabel
          UserName = 'Label107'
          Caption = 'Otorgado '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 4233
          mmLeft = 0
          mmTop = 529
          mmWidth = 19050
          BandType = 3
          GroupNo = 1
        end
        object ppLabel108: TppLabel
          UserName = 'Label108'
          Caption = ' - '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 12cpi'
          Font.Size = 12
          Font.Style = [fsBold]
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 34131
          mmTop = 265
          mmWidth = 3175
          BandType = 3
          GroupNo = 1
        end
        object ppLine23: TppLine
          UserName = 'Line23'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 265
          mmLeft = 529
          mmTop = 15610
          mmWidth = 198702
          BandType = 3
          GroupNo = 1
        end
        object ppLabel109: TppLabel
          UserName = 'Label109'
          AutoSize = False
          Caption = 'Use'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 3440
          mmLeft = 0
          mmTop = 11906
          mmWidth = 5821
          BandType = 3
          GroupNo = 1
        end
        object ppLabel110: TppLabel
          UserName = 'Label110'
          AutoSize = False
          Caption = 'Codigo'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 6085
          mmTop = 8202
          mmWidth = 14552
          BandType = 3
          GroupNo = 1
        end
        object ppLabel111: TppLabel
          UserName = 'Label1101'
          AutoSize = False
          Caption = 'Apellidos y Nombres               '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 21696
          mmTop = 11906
          mmWidth = 39158
          BandType = 3
          GroupNo = 1
        end
        object ppLabel112: TppLabel
          UserName = 'Label112'
          AutoSize = False
          Caption = 'Credito          '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 62177
          mmTop = 11906
          mmWidth = 11642
          BandType = 3
          GroupNo = 1
        end
        object ppLabel113: TppLabel
          UserName = 'Label113'
          AutoSize = False
          Caption = 'Aprobado   '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 74877
          mmTop = 11906
          mmWidth = 14552
          BandType = 3
          GroupNo = 1
        end
        object ppLabel114: TppLabel
          UserName = 'Label114'
          AutoSize = False
          Caption = 'Desembolsar'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 121179
          mmTop = 11906
          mmWidth = 16669
          BandType = 3
          GroupNo = 1
        end
        object ppLabel115: TppLabel
          UserName = 'Label115'
          AutoSize = False
          Caption = 'Descontado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 90223
          mmTop = 11906
          mmWidth = 16404
          BandType = 3
          GroupNo = 1
        end
        object ppLabel116: TppLabel
          UserName = 'Label1102'
          AutoSize = False
          Caption = 'Modular'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 6085
          mmTop = 11906
          mmWidth = 14552
          BandType = 3
          GroupNo = 1
        end
        object ppShape4: TppShape
          UserName = 'Shape4'
          Pen.Style = psDot
          mmHeight = 8731
          mmLeft = 156369
          mmTop = 7144
          mmWidth = 13758
          BandType = 3
          GroupNo = 1
        end
        object ppLabel117: TppLabel
          UserName = 'Label117'
          AutoSize = False
          Caption = 'Comprob.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 156898
          mmTop = 11906
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel118: TppLabel
          UserName = 'Label118'
          AutoSize = False
          Caption = 'Nro.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 157163
          mmTop = 8202
          mmWidth = 5821
          BandType = 3
          GroupNo = 1
        end
        object ppShape5: TppShape
          UserName = 'Shape5'
          Pen.Style = psDot
          mmHeight = 8731
          mmLeft = 169863
          mmTop = 7144
          mmWidth = 15610
          BandType = 3
          GroupNo = 1
        end
        object ppShape6: TppShape
          UserName = 'Shape6'
          Pen.Style = psDot
          mmHeight = 8731
          mmLeft = 185209
          mmTop = 7144
          mmWidth = 14288
          BandType = 3
          GroupNo = 1
        end
        object ppLabel119: TppLabel
          UserName = 'Label119'
          AutoSize = False
          Caption = 'Fecha'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 170921
          mmTop = 8202
          mmWidth = 8996
          BandType = 3
          GroupNo = 1
        end
        object ppLabel120: TppLabel
          UserName = 'Label120'
          AutoSize = False
          Caption = 'Desembol.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 170657
          mmTop = 11906
          mmWidth = 13494
          BandType = 3
          GroupNo = 1
        end
        object ppLabel121: TppLabel
          UserName = 'Label121'
          AutoSize = False
          Caption = 'Cajero(a)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 7
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 186796
          mmTop = 11642
          mmWidth = 10848
          BandType = 3
          GroupNo = 1
        end
        object ppLine27: TppLine
          UserName = 'Line27'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 265
          mmLeft = 0
          mmTop = 7144
          mmWidth = 199232
          BandType = 3
          GroupNo = 1
        end
        object ppLabel128: TppLabel
          UserName = 'Label128'
          AutoSize = False
          Caption = 'Numero'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 62177
          mmTop = 7938
          mmWidth = 11642
          BandType = 3
          GroupNo = 1
        end
        object ppLabel129: TppLabel
          UserName = 'Label129'
          AutoSize = False
          Caption = 'Monto'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 74877
          mmTop = 7938
          mmWidth = 14552
          BandType = 3
          GroupNo = 1
        end
        object ppLabel130: TppLabel
          UserName = 'Label130'
          AutoSize = False
          Caption = 'Monto'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 90223
          mmTop = 7938
          mmWidth = 16404
          BandType = 3
          GroupNo = 1
        end
        object ppLabel131: TppLabel
          UserName = 'Label131'
          AutoSize = False
          Caption = 'Monto Por'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 121179
          mmTop = 8202
          mmWidth = 13229
          BandType = 3
          GroupNo = 1
        end
        object ppLabel132: TppLabel
          UserName = 'Label132'
          AutoSize = False
          Caption = 'Otorg. Por'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 107421
          mmTop = 11906
          mmWidth = 13229
          BandType = 3
          GroupNo = 1
        end
        object ppLabel1: TppLabel
          UserName = 'Label1'
          AutoSize = False
          Caption = 'Monto'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 138377
          mmTop = 8202
          mmWidth = 13229
          BandType = 3
          GroupNo = 1
        end
        object ppLabel2: TppLabel
          UserName = 'Label2'
          AutoSize = False
          Caption = 'Desembolsado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 138377
          mmTop = 11906
          mmWidth = 17198
          BandType = 3
          GroupNo = 1
        end
      end
      object ppGroupFooterBand14: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 6615
        mmPrintPosition = 0
        object ppLine24: TppLine
          UserName = 'Line24'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1323
          mmLeft = 0
          mmTop = 265
          mmWidth = 199496
          BandType = 5
          GroupNo = 1
        end
        object ppLabel122: TppLabel
          UserName = 'Label122'
          AutoSize = False
          Caption = 'Total Origen de Otorgamiento '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 3440
          mmLeft = 25665
          mmTop = 1588
          mmWidth = 38629
          BandType = 5
          GroupNo = 1
        end
        object ppLabel123: TppLabel
          UserName = 'Label123'
          AutoSize = False
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 3704
          mmLeft = 65617
          mmTop = 1588
          mmWidth = 2910
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc71: TppDBCalc
          UserName = 'DBCalc71'
          DataField = 'CREMTOOTOR'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup14
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 71702
          mmTop = 1323
          mmWidth = 18256
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc72: TppDBCalc
          UserName = 'DBCalc72'
          DataField = 'CREMTONABO'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup14
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 90752
          mmTop = 1323
          mmWidth = 15081
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc73: TppDBCalc
          UserName = 'DBCalc73'
          DataField = 'CREMTOGIR'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup14
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 116417
          mmTop = 1323
          mmWidth = 19844
          BandType = 5
          GroupNo = 1
        end
        object ppLine29: TppLine
          UserName = 'Line29'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 265
          mmLeft = 0
          mmTop = 5556
          mmWidth = 199496
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc3: TppDBCalc
          UserName = 'DBCalc3'
          DataField = 'PAGADO'
          DataPipeline = ppDBDatos
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          ResetGroup = ppGroup14
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDatos'
          mmHeight = 3440
          mmLeft = 136790
          mmTop = 1058
          mmWidth = 16669
          BandType = 5
          GroupNo = 1
        end
      end
    end
  end
  object ppDBDatos: TppDBPipeline
    DataSource = DM1.dsQry1
    UserName = 'DBDatos'
    Left = 56
    Top = 104
  end
  object ppDbData: TppDBPipeline
    DataSource = DM1.dsQry1
    UserName = 'DbData'
    Left = 108
    Top = 119
  end
  object ppRepNominal: TppReport
    AutoStop = False
    DataPipeline = ppDbData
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
    Template.FileName = 'F:\SOLREPO\CRE\RepFrmDes.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 148
    Top = 119
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDbData'
    object ppHeaderBand4: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 28310
      mmPrintPosition = 0
      object ppLblTitulo: TppLabel
        UserName = 'LblTitulo'
        AutoSize = False
        Caption = 'LblTitulo'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 12
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5027
        mmLeft = 2117
        mmTop = 14552
        mmWidth = 198702
        BandType = 0
      end
      object ppLblFrmDes: TppLabel
        UserName = 'LblFrmDes'
        AutoSize = False
        Caption = 'LblFrmDes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 35454
        mmTop = 21960
        mmWidth = 129911
        BandType = 0
      end
      object ppLabel63: TppLabel
        UserName = 'Label63'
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
      object ppLabel72: TppLabel
        UserName = 'Label107'
        Caption = 'Sistema De Creditos y Cobranzas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 0
        mmTop = 4498
        mmWidth = 43656
        BandType = 0
      end
      object ppLabel73: TppLabel
        UserName = 'Label73'
        Caption = 'Fecha   :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel74: TppLabel
        UserName = 'Label74'
        Caption = 'Hora     :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel75: TppLabel
        UserName = 'Label75'
        Caption = 'Pag      :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 11113
        BandType = 0
      end
      object ppSystemVariable7: TppSystemVariable
        UserName = 'SystemVariable7'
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
      object ppSystemVariable8: TppSystemVariable
        UserName = 'SystemVariable8'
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
      object ppSystemVariable9: TppSystemVariable
        UserName = 'SystemVariable9'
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
      object ppLabel77: TppLabel
        UserName = 'Label77'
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
      object ppLabel78: TppLabel
        UserName = 'Label78'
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
      object ppLabel79: TppLabel
        UserName = 'Label79'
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
    object ppDetailBand4: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 4233
      mmPrintPosition = 0
      object ppDBText58: TppDBText
        UserName = 'DBText58'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDbData
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 3969
        mmTop = 0
        mmWidth = 17198
        BandType = 4
      end
      object ppDBText59: TppDBText
        UserName = 'DBText59'
        DataField = 'ASOAPENOM'
        DataPipeline = ppDbData
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 22225
        mmTop = 0
        mmWidth = 52652
        BandType = 4
      end
      object ppDBText60: TppDBText
        UserName = 'DBText60'
        DataField = 'CREMTOOTOR'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 76729
        mmTop = 0
        mmWidth = 27517
        BandType = 4
      end
      object ppDBText61: TppDBText
        UserName = 'DBText601'
        DataField = 'CREMTONABO'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 105834
        mmTop = 0
        mmWidth = 27517
        BandType = 4
      end
      object ppDBText62: TppDBText
        UserName = 'DBText602'
        DataField = 'CREMTOGIR'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 134673
        mmTop = 0
        mmWidth = 27517
        BandType = 4
      end
      object ppDBText63: TppDBText
        UserName = 'DBText63'
        DataField = 'CREFOTORG'
        DataPipeline = ppDbData
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 174096
        mmTop = 0
        mmWidth = 17198
        BandType = 4
      end
    end
    object ppSummaryBand3: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 8202
      mmPrintPosition = 0
      object ppLine21: TppLine
        UserName = 'Line201'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 0
        mmTop = 529
        mmWidth = 200290
        BandType = 7
      end
      object ppLabel102: TppLabel
        UserName = 'Label1001'
        Caption = 'Total Por General   '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 28840
        mmTop = 1588
        mmWidth = 25400
        BandType = 7
      end
      object ppLabel103: TppLabel
        UserName = 'Label103'
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4498
        mmLeft = 63236
        mmTop = 1323
        mmWidth = 2117
        BandType = 7
      end
      object ppLine22: TppLine
        UserName = 'Line22'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 0
        mmTop = 6879
        mmWidth = 200290
        BandType = 7
      end
      object ppDBCalc68: TppDBCalc
        UserName = 'DBCalc68'
        DataField = 'CREMTOOTOR'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 75936
        mmTop = 1588
        mmWidth = 27781
        BandType = 7
      end
      object ppDBCalc69: TppDBCalc
        UserName = 'DBCalc69'
        DataField = 'CREMTONABO'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 105304
        mmTop = 1588
        mmWidth = 27781
        BandType = 7
      end
      object ppDBCalc70: TppDBCalc
        UserName = 'DBCalc70'
        DataField = 'CREMTOGIR'
        DataPipeline = ppDbData
        DisplayFormat = '###,###,##0.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDbData'
        mmHeight = 4233
        mmLeft = 134144
        mmTop = 1588
        mmWidth = 27781
        BandType = 7
      end
    end
    object ppGroup11: TppGroup
      BreakName = 'DPTOID'
      DataPipeline = ppDbData
      KeepTogether = True
      OutlineSettings.CreateNode = True
      UserName = 'Group11'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDbData'
      object ppGroupHeaderBand11: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 12700
        mmPrintPosition = 0
        object ppDBText54: TppDBText
          UserName = 'DBText54'
          DataField = 'DPTOID'
          DataPipeline = ppDbData
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 3704
          mmTop = 7408
          mmWidth = 4233
          BandType = 3
          GroupNo = 0
        end
        object ppDBText55: TppDBText
          UserName = 'DBText55'
          DataField = 'DPTODES'
          DataPipeline = ppDbData
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 10319
          mmTop = 7408
          mmWidth = 82021
          BandType = 3
          GroupNo = 0
        end
        object ppLabel88: TppLabel
          UserName = 'Label88'
          Caption = '-'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 8467
          mmTop = 7408
          mmWidth = 1270
          BandType = 3
          GroupNo = 0
        end
        object ppLabel91: TppLabel
          UserName = 'Label901'
          Caption = 'Departamento   '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 3704
          mmTop = 2117
          mmWidth = 19050
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand11: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 8731
        mmPrintPosition = 0
        object ppLabel100: TppLabel
          UserName = 'Label100'
          Caption = 'Total Por Departamento '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 28575
          mmTop = 2646
          mmWidth = 29210
          BandType = 5
          GroupNo = 0
        end
        object ppLabel101: TppLabel
          UserName = 'Label101'
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4498
          mmLeft = 63236
          mmTop = 2646
          mmWidth = 2117
          BandType = 5
          GroupNo = 0
        end
        object ppLine20: TppLine
          UserName = 'Line20'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1323
          mmLeft = 0
          mmTop = 0
          mmWidth = 200290
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc65: TppDBCalc
          UserName = 'DBCalc65'
          DataField = 'CREMTOOTOR'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup11
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 75936
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc66: TppDBCalc
          UserName = 'DBCalc66'
          DataField = 'CREMTONABO'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup11
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 105304
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc67: TppDBCalc
          UserName = 'DBCalc67'
          DataField = 'CREMTOGIR'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup11
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 134144
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppGroup12: TppGroup
      BreakName = 'USEID'
      DataPipeline = ppDbData
      KeepTogether = True
      OutlineSettings.CreateNode = True
      UserName = 'Group12'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDbData'
      object ppGroupHeaderBand12: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 18256
        mmPrintPosition = 0
        object ppDBText56: TppDBText
          UserName = 'DBText56'
          DataField = 'USEID'
          DataPipeline = ppDbData
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 3704
          mmTop = 6085
          mmWidth = 3969
          BandType = 3
          GroupNo = 1
        end
        object ppLabel89: TppLabel
          UserName = 'Label89'
          Caption = '-'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 7938
          mmTop = 6085
          mmWidth = 1323
          BandType = 3
          GroupNo = 1
        end
        object ppDBText57: TppDBText
          UserName = 'DBText57'
          DataField = 'USENOM'
          DataPipeline = ppDbData
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 9790
          mmTop = 6085
          mmWidth = 75936
          BandType = 3
          GroupNo = 1
        end
        object ppLabel90: TppLabel
          UserName = 'Label90'
          Caption = 'Use '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 3704
          mmTop = 794
          mmWidth = 5080
          BandType = 3
          GroupNo = 1
        end
        object ppLabel92: TppLabel
          UserName = 'Label92'
          Caption = 'Cod.Modular'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 3704
          mmTop = 12435
          mmWidth = 17463
          BandType = 3
          GroupNo = 1
        end
        object ppLabel93: TppLabel
          UserName = 'Label93'
          Caption = 'Apellidos y Nombres'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 22490
          mmTop = 12435
          mmWidth = 39423
          BandType = 3
          GroupNo = 1
        end
        object ppLabel94: TppLabel
          UserName = 'Label94'
          Caption = 'Monto Otorgado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 4233
          mmLeft = 80433
          mmTop = 12435
          mmWidth = 23548
          BandType = 3
          GroupNo = 1
        end
        object ppLabel95: TppLabel
          UserName = 'Label95'
          Caption = 'Monto Descontado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 4233
          mmLeft = 107686
          mmTop = 12435
          mmWidth = 25135
          BandType = 3
          GroupNo = 1
        end
        object ppLabel96: TppLabel
          UserName = 'Label96'
          Caption = 'Monto Girado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 4233
          mmLeft = 139171
          mmTop = 12435
          mmWidth = 22754
          BandType = 3
          GroupNo = 1
        end
        object ppLabel97: TppLabel
          UserName = 'Label97'
          Caption = 'Fecha De Otorgado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 8
          Font.Style = []
          TextAlignment = taCentered
          Transparent = True
          mmHeight = 4233
          mmLeft = 165365
          mmTop = 12435
          mmWidth = 26458
          BandType = 3
          GroupNo = 1
        end
        object ppLine18: TppLine
          UserName = 'Line18'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 529
          mmLeft = 0
          mmTop = 17198
          mmWidth = 200290
          BandType = 3
          GroupNo = 1
        end
      end
      object ppGroupFooterBand12: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 7673
        mmPrintPosition = 0
        object ppLine19: TppLine
          UserName = 'Line19'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1323
          mmLeft = 0
          mmTop = 265
          mmWidth = 200290
          BandType = 5
          GroupNo = 1
        end
        object ppLabel98: TppLabel
          UserName = 'Label902'
          Caption = 'Total Por Use      '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 28575
          mmTop = 2381
          mmWidth = 24130
          BandType = 5
          GroupNo = 1
        end
        object ppLabel99: TppLabel
          UserName = 'Label99'
          Caption = ':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = []
          Transparent = True
          mmHeight = 4498
          mmLeft = 63236
          mmTop = 2381
          mmWidth = 2117
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc62: TppDBCalc
          UserName = 'DBCalc62'
          DataField = 'CREMTOOTOR'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup12
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 76200
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc63: TppDBCalc
          UserName = 'DBCalc63'
          DataField = 'CREMTONABO'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup12
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 105569
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc64: TppDBCalc
          UserName = 'DBCalc64'
          DataField = 'CREMTOGIR'
          DataPipeline = ppDbData
          DisplayFormat = '###,###,##0.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Roman 20cpi'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup12
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDbData'
          mmHeight = 4233
          mmLeft = 134409
          mmTop = 2381
          mmWidth = 27781
          BandType = 5
          GroupNo = 1
        end
      end
    end
  end
end
