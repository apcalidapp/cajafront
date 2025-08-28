object FreimRecDes: TFreimRecDes
  Left = 436
  Top = 233
  BorderStyle = bsDialog
  Caption = 'Reimpresi'#243'n de recibo de desembolso en efectivo'
  ClientHeight = 471
  ClientWidth = 797
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object gbCtrlOto: TGroupBox
    Left = 1
    Top = 1
    Width = 464
    Height = 72
    Caption = ' Desembolso en Efectivo '
    TabOrder = 0
    object Label2: TLabel
      Left = 10
      Top = 17
      Width = 109
      Height = 13
      Caption = 'Fecha de otorgamiento'
    end
    object Label3: TLabel
      Left = 127
      Top = 17
      Width = 108
      Height = 13
      Caption = 'Origen de  desembolso'
    end
    object DBLkOfiDes: TwwDBLookupCombo
      Left = 128
      Top = 35
      Width = 45
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'OFDESID'#9'2'#9'Codigo'#9'F'
        'OFDESNOM'#9'30'#9'Descripci'#243'n'#9'F')
      LookupTable = DM1.cdsOfDes
      LookupField = 'OFDESID'
      Options = [loColLines, loRowLines]
      ParentFont = False
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLkOfiDesChange
      OnExit = DBLkOfiDesExit
    end
    object btnprocesar: TBitBtn
      Left = 371
      Top = 25
      Width = 78
      Height = 28
      Caption = 'Procesar'
      TabOrder = 2
      OnClick = btnprocesarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00370777033333
        3330337F3F7F33333F3787070003333707303F737773333373F7007703333330
        700077337F3333373777887007333337007733F773F333337733700070333333
        077037773733333F7F37703707333300080737F373333377737F003333333307
        78087733FFF3337FFF7F33300033330008073F3777F33F777F73073070370733
        078073F7F7FF73F37FF7700070007037007837773777F73377FF007777700730
        70007733FFF77F37377707700077033707307F37773F7FFF7337080777070003
        3330737F3F7F777F333778080707770333333F7F737F3F7F3333080787070003
        33337F73FF737773333307800077033333337337773373333333}
      NumGlyphs = 2
    end
    object Panel2: TPanel
      Left = 178
      Top = 34
      Width = 185
      Height = 23
      Caption = 'Panel1'
      TabOrder = 3
      object EdtOfiDes: TEdit
        Left = 1
        Top = 1
        Width = 182
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object DtpFecIni: TwwDBDateTimePicker
      Left = 10
      Top = 35
      Width = 89
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
    end
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 698
    Top = 435
    Width = 93
    Height = 27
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
  object fcImpRecibo: TfcShapeBtn
    Left = 598
    Top = 435
    Width = 94
    Height = 27
    Cursor = crHandPoint
    Hint = 'Imprimir recibo de desembolso'
    Caption = 'Imprimir'
    Color = clBtnFace
    DitherColor = clWhite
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
    OnClick = fcImpReciboClick
  end
  object gpbPAgos: TGroupBox
    Left = 3
    Top = 81
    Width = 787
    Height = 350
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object PageControl1: TPageControl
      Left = 6
      Top = 16
      Width = 777
      Height = 327
      Cursor = crHandPoint
      ActivePage = TabSheet1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = PageControl1Change
      object TabSheet1: TTabSheet
        Caption = 'Desembolso de Cr'#233'ditos'
        object dbgPAgos: TwwDBGrid
          Left = 0
          Top = 1
          Width = 769
          Height = 290
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'ASOCODMOD'#9'10'#9'C.Modular'#9#9
            'ASOAPENOM'#9'45'#9'Apellido y Nombres(D.N.I.)'#9#9
            'ASODNI'#9'9'#9'D.N.I.'#9#9
            'MONTOSOL'#9'15'#9'Desemb (S/.)'#9#9
            'DOCUMENTO'#9'7'#9'Recibo N'#176#9#9
            'FECPAGO'#9'10'#9'F.Desemb.'#9#9
            'ANULADO'#9'1'#9'Anul '#9#9
            'CREDID'#9'16'#9'N'#176' Credito'#9#9)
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
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Serif'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Devoluci'#243'n de Cuotas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        object dbgPagosDev: TwwDBGrid
          Left = 0
          Top = 1
          Width = 769
          Height = 290
          DisableThemesInTitle = False
          Selected.Strings = (
            'ASOCODMOD'#9'10'#9'C.Modular'#9#9
            'ASOAPENOM'#9'45'#9'Apellido y Nombres(D.N.I.)'#9#9
            'ASODNI'#9'9'#9'D.N.I.'#9#9
            'MONTOSOL'#9'15'#9'Desemb (S/.)'#9#9
            'DOCUMENTO'#9'7'#9'Recibo N'#176#9#9
            'FECPAGO'#9'10'#9'F.Desemb.'#9#9
            'ANULADO'#9'1'#9'Anul '#9#9
            'CREDID'#9'16'#9'N'#176' Credito'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          DataSource = DM1.dsProvin
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Serif'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Devoluci'#243'n de Aportes'
        ImageIndex = 2
        object dbgPagosDevApo: TwwDBGrid
          Left = 0
          Top = 1
          Width = 769
          Height = 290
          DisableThemesInTitle = False
          Selected.Strings = (
            'ASOCODMOD'#9'10'#9'C.Modular'#9#9
            'ASOAPENOM'#9'45'#9'Apellido y Nombres(D.N.I.)'#9#9
            'ASODNI'#9'9'#9'D.N.I.'#9#9
            'MONTOSOL'#9'15'#9'Desemb (S/.)'#9#9
            'DOCUMENTO'#9'7'#9'Recibo N'#176#9#9
            'FECPAGO'#9'10'#9'F.Desemb.'#9#9
            'ANULADO'#9'1'#9'Anul '#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          DataSource = DM1.dsProf
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Serif'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Devoluci'#243'n Exc. FSC'
        ImageIndex = 3
        object dbgPagosDevExcFSC: TwwDBGrid
          Left = 0
          Top = 1
          Width = 769
          Height = 290
          DisableThemesInTitle = False
          Selected.Strings = (
            'ASOCODMOD'#9'10'#9'C.Modular'#9#9
            'ASOAPENOM'#9'45'#9'Apellido y Nombres(D.N.I.)'#9#9
            'ASODNI'#9'9'#9'D.N.I.'#9#9
            'MONTOSOL'#9'15'#9'Desemb (S/.)'#9#9
            'DOCUMENTO'#9'7'#9'Recibo N'#176#9#9
            'FECPAGO'#9'10'#9'F.Desemb.'#9#9
            'ANULADO'#9'1'#9'Anul '#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          DataSource = DM1.dsPlantilla
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Serif'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
      end
    end
  end
end
