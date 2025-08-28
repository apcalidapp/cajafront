object fDesEfe: TfDesEfe
  Left = 355
  Top = 231
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Egresos'
  ClientHeight = 531
  ClientWidth = 794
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
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object shpBuscar: TShape
    Left = 127
    Top = 57
    Width = 464
    Height = 39
  end
  object lblRegistros: TLabel
    Left = 602
    Top = 75
    Width = 126
    Height = 19
    Cursor = crHandPoint
    Hint = 'Click Para Mostrar Creditos x Desembolsar'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'lblRegistros'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = 'MS Serif'
    Font.Style = [fsBold, fsUnderline]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    OnClick = lblRegistrosClick
  end
  object gpbPAgos: TGroupBox
    Left = 3
    Top = 97
    Width = 787
    Height = 350
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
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
          OnDrawDataCell = dbgPAgosDrawDataCell
          OnDblClick = dbgPAgosDblClick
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
          OnDrawDataCell = dbgPagosDevDrawDataCell
          OnDblClick = dbgPagosDevDblClick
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
          OnDrawDataCell = dbgPagosDevApoDrawDataCell
          OnDblClick = dbgPagosDevApoDblClick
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
          OnDrawDataCell = dbgPagosDevExcFSCDrawDataCell
          OnDblClick = dbgPagosDevExcFSCDblClick
        end
      end
    end
  end
  object rdgEstAso: TRadioGroup
    Left = 3
    Top = -1
    Width = 318
    Height = 51
    Cursor = crHandPoint
    Caption = 'Estado del Asociado  '
    Columns = 3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Items.Strings = (
      'Activo'
      'Cesante'
      'Contratado')
    ParentFont = False
    TabOrder = 1
    OnClick = rdgEstAsoClick
  end
  object rdgEstDes: TRadioGroup
    Left = 323
    Top = 0
    Width = 266
    Height = 51
    Cursor = crHandPoint
    Caption = 'Estado Desembolso'
    Columns = 3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      'Por Pagar  '
      'Pagados    '
      'Todos')
    ParentFont = False
    TabOrder = 2
    OnClick = rdgEstDesClick
  end
  object grpFecDes: TGroupBox
    Left = 592
    Top = 2
    Width = 194
    Height = 49
    Caption = 'Fecha Desembolso'
    TabOrder = 3
    object dbdtFecOtorga: TwwDBDateTimePicker
      Left = 9
      Top = 17
      Width = 106
      Height = 24
      Cursor = crHandPoint
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 0
      DisplayFormat = 'dd/mm/yyyy'
    end
    object Z2sbtnMstReg: TfcShapeBtn
      Left = 142
      Top = 12
      Width = 32
      Height = 32
      Cursor = crHandPoint
      Hint = 'Mostrar Registros'
      Color = 10207162
      DitherColor = clWhite
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeStyle = fbsHighlight
      Shape = bsEllipse
      ShowHint = True
      TabOrder = 1
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = Z2sbtnMstRegClick
    end
  end
  object grpBusAso: TGroupBox
    Left = 3
    Top = 448
    Width = 364
    Height = 47
    Caption = 'Buscar Asociado'
    TabOrder = 4
    object z2bbtnBuscar: TfcShapeBtn
      Left = 371
      Top = 11
      Width = 32
      Height = 31
      Hint = 'Buscar Asociado'
      Color = 10207162
      DitherColor = clWhite
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeStyle = fbsHighlight
      Shape = bsEllipse
      ShowHint = True
      TabOrder = 0
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
    end
    object edtBuscar: TEdit
      Left = 5
      Top = 15
      Width = 349
      Height = 24
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnChange = edtBuscarChange
      OnKeyPress = edtBuscarKeyPress
    end
  end
  object grbSrb000: TGroupBox
    Left = 369
    Top = 448
    Width = 415
    Height = 47
    Caption = 'Deposito Serbanco'
    TabOrder = 5
    Visible = False
    object Label1: TLabel
      Left = 29
      Top = 20
      Width = 30
      Height = 13
      Caption = 'Fecha'
    end
    object Label2: TLabel
      Left = 192
      Top = 20
      Width = 55
      Height = 13
      Caption = 'Documento'
    end
    object bitGrabar: TfcShapeBtn
      Left = 372
      Top = 14
      Width = 30
      Height = 31
      Cursor = crHandPoint
      Hint = 'Grabar'
      Color = 10207162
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
      Shape = bsEllipse
      ShowHint = True
      TabOrder = 0
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = bitGrabarClick
    end
    object DtpFecPag: TwwDBDateTimePicker
      Left = 70
      Top = 15
      Width = 107
      Height = 24
      Cursor = crHandPoint
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 1
      DisplayFormat = 'DD/MM/YYYY'
    end
    object EdtDocPag: TEdit
      Left = 254
      Top = 15
      Width = 104
      Height = 24
      Cursor = crHandPoint
      CharCase = ecUpperCase
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnExit = EdtDocPagExit
    end
  end
  object BitMaxMon: TBitBtn
    Left = 8
    Top = 500
    Width = 183
    Height = 27
    Cursor = crHandPoint
    Hint = 'Maximos Montos x Desembolsar'
    Caption = 'Maximos Montos x Desembolsar'
    TabOrder = 6
    OnClick = BitMaxMonClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
      0EEE333377777777777733330FF00FBFB0EE33337F37733F377733330F0BFB0B
      FB0E33337F73FF73337733330FF000BFBFB033337F377733333733330FFF0BFB
      FBF033337FFF733F333733300000BF0FBFB03FF77777F3733F37000FBFB0F0FB
      0BF077733FF7F7FF7337E0FB00000000BF0077F377777777F377E0BFBFBFBFB0
      F0F077F3333FFFF7F737E0FBFB0000000FF077F3337777777337E0BFBFBFBFB0
      FFF077F3333FFFF73FF7E0FBFB00000F000077FF337777737777E00FBFBFB0FF
      0FF07773FFFFF7337F37003000000FFF0F037737777773337F7333330FFFFFFF
      003333337FFFFFFF773333330000000003333333777777777333}
    NumGlyphs = 2
  end
  object BitCajeros: TfcShapeBtn
    Left = 193
    Top = 500
    Width = 82
    Height = 27
    Cursor = crHandPoint
    Hint = 'Anular'
    Caption = 'Cajeros'
    Color = clBtnFace
    DitherColor = clWhite
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000C40E0000C40E000000000000000000003B3B58838300
      7777008E8E003737000000006363009A9A00000000546F22584400000000A5A5
      00000000A5A500373700646400FAFA00FFFF006B6B00DADA008B8B00ECEC0087
      8700A2930016B6A100879212616D9E9622707000181800878796000000E1E100
      6F6F009A9A00FFFF0050501D2929533737009F93003B8A9E00D4D4B5C3C32C28
      3573737FFFFFFFFFFFFFFFFFFF636387585800FFFF003B3B149191A19D9D9D46
      464E624A5A00DFDFABABABFFFFFF0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      0000000000229D9DA45F5F5F3A3A3A0000002F22220D8787C8B9B97F7F7F8181
      813C3C3C3D3D3DFFFFFFFFFFFFD3D3D348484C1D1D1D6B6B6B8D8D8D8D8D8D93
      9393B0B0B0483B3BE1E1E1FEFEFEFFFFFFFFFFFF606060FFFFFFFFFFFF2F2F2F
      0000000000003F3F3F8D8D8D8787878787875B5B5B2C2C2CE1E1E1DEDEDEFFFF
      FF9E9E9E000000FFFFFFE9E9E90000000000000000006F6F6F89898985858598
      9898A1A1A13F3F3FECECECE1E1E1FFFFFF9292928C8C8C686868000000000000
      000000585858999999878787838383B9B9B9B0B0B0636363424242D9E8E8FF5B
      5BFFFFFF686868FFFFFF00000000000000000000000048484895959591919100
      0000B9B9B93D3535D5CECEC6C6C67F8E8E6D6D6D807C7CFFFFFF000000000000
      0000000000000000003F3F3F8989899A9A9A00000090DBDB065353FFE2E2DEC4
      C4F0D6D61F3838D3CFCF4848480000000000000000000000004C4C4CC3C3C3F5
      F5F5281F1F87C3C32FB5B500B7B700E8E800B2B22FFFFF7A6262E1E1E1000000
      00000000000000000000000000000000000000000094D0D07EF5F500FFFF00FF
      FF00FFFF1F4A4AFFFFFFFFFFFF26262600000000000000000000000000000000
      0000000000002222225B5B006969006767875757FFFFFFFFFFFFFFFFFFFFFFFF
      878787000000000000000000000000000000E1E1E1FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    NumGlyphs = 0
    Options = [boFocusable]
    ParentClipping = True
    ParentShowHint = False
    RoundRectBias = 25
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 7
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = BitCajerosClick
  end
  object z2bbtnAnula: TfcShapeBtn
    Left = 280
    Top = 500
    Width = 94
    Height = 27
    Cursor = crHandPoint
    Hint = 'Anular'
    Caption = 'Anular'
    Color = clBtnFace
    DitherColor = clWhite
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
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 8
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnAnulaClick
  end
  object BitConciliar: TBitBtn
    Left = 380
    Top = 500
    Width = 93
    Height = 27
    Cursor = crHandPoint
    Hint = 'Pagar Desde'
    Caption = 'Conciliaci'#243'n'
    TabOrder = 9
    OnClick = BitConciliarClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
      0EEE333377777777777733330FF00FBFB0EE33337F37733F377733330F0BFB0B
      FB0E33337F73FF73337733330FF000BFBFB033337F377733333733330FFF0BFB
      FBF033337FFF733F333733300000BF0FBFB03FF77777F3733F37000FBFB0F0FB
      0BF077733FF7F7FF7337E0FB00000000BF0077F377777777F377E0BFBFBFBFB0
      F0F077F3333FFFF7F737E0FBFB0000000FF077F3337777777337E0BFBFBFBFB0
      FFF077F3333FFFF73FF7E0FBFB00000F000077FF337777737777E00FBFBFB0FF
      0FF07773FFFFF7337F37003000000FFF0F037737777773337F7333330FFFFFFF
      003333337FFFFFFF773333330000000003333333777777777333}
    NumGlyphs = 2
  end
  object z2bbtnValImp: TfcShapeBtn
    Left = 478
    Top = 500
    Width = 110
    Height = 27
    Cursor = crHandPoint
    Hint = 'Validar Impresi'#243'n'
    Caption = 'Valida Impresi'#243'n'
    Color = clBtnFace
    DitherColor = clWhite
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000C40E0000C40E00000000000000000000FFFFFF767676
      8686868686868686868686868686868686868686868686868D8D8D777777FFFF
      FFFFFFFFFFFFFFFFFFFF1D1D1D9292838E8E7F8E8E7F8A8A8377777777777777
      77777777777F7F7F2626267E7E7EFFFFFFFFFFFFFFFFFFFFFFFF9393845F5FF7
      2020BF2020C6575795FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080767676FFFF
      FFFFFFFFFFFFFFFFFFFF8787787C7CFFFFFFFFFFFFFF0F0FB8FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFF787878767676FFFFFFFFFFFFFFFFFFFFFFFF8787788080FF
      FFFFFFFFFFFF0F0FB1FFFFFFFFFFFF6F6F6FD3CFCFFFFFFF807878767676FFFF
      FFFFFFFFFFFFFFFFFFFF8F8F781919FF7B7BFF7373FF4848E1FFFFFFFFFFFF00
      00000000003FD5D53F78788D8282969696FFFFFFFFFFFFFFFFFF7C7C7CFFFFEC
      B1B19ADDDDC6D5D5B8FFFFFFFFFFFF8F707000DDDD00C4C400D2D258878E7689
      89969696FFFFFFFFFFFF8F8F783333FF00002248488F1D1DCAFFFFFFFFFFFFD3
      FFFF00BCBC00C0C600E8EFFF3300F00014679595969696FFFFFF8F8F805050E1
      0000000000003F3F8EFFFFFFFFFFFFFFFFFF26B7BF1DFFC4FF0000FF5800FF50
      00F00014679595A1A1A19797870000709F9F80FFFFF0000000FFFFFFFFFFFFFF
      FFFFBCCBCBFF0000FFC500FF0000FF5800FF5000F000146B99998787789A9AFF
      8E8EFF8E8EFF48482F1D1D1DFFFFFFFFFFFFFFFFFFFF2626FF0000FFC500FF00
      00FF5800FF5000E50F228B8B7C5F5FE82020B12525BB50508E000000141414FF
      FFFFFFFFFFFFFFFFFF3737FF0000FFC500FF0000FF5800FF4C008787787C7CFF
      FFFFFFFFFFFF1D1DC3E9E9DA6F6F6FB5B5B5FFFFFFFFFFFF5C8B8BEF1414FF00
      00FFC500FF0000FF58008787788080FFFFFFFFFFFFFF0F0FB1FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFF7878786A9999FF3737FF0000FFC500FF00009797802626FF
      7F7FFF7B7BFF5050E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080666666FFFF
      FFFF2626FF0000FFB50037373796967F8787778787778A8A7B77777777777777
      77777777777F7F7F1D1D1DFFFFFFFFFFFFFFFFFFFF3F3FFF0000}
    NumGlyphs = 0
    Options = [boFocusable]
    ParentClipping = True
    ParentShowHint = False
    RoundRectBias = 25
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 10
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnValImpClick
  end
  object z2bbtnSalir: TfcShapeBtn
    Left = 690
    Top = 500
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
    TabOrder = 11
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = z2bbtnSalirClick
  end
  object pnlMaxMto: TPanel
    Left = 206
    Top = 213
    Width = 417
    Height = 209
    Color = 10207162
    TabOrder = 12
    Visible = False
    object BitClose: TfcShapeBtn
      Left = 285
      Top = 167
      Width = 102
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
    object GroupBox2: TGroupBox
      Left = 5
      Top = 23
      Width = 407
      Height = 133
      TabOrder = 1
      object dtgMaxMot: TwwDBGrid
        Left = 4
        Top = 10
        Width = 397
        Height = 115
        Cursor = crHandPoint
        DisableThemesInTitle = False
        Selected.Strings = (
          'DESCRIPCION'#9'45'#9'Clasificaci'#243'n'
          'MAXMTOEFE'#9'17'#9'Monto Maximo'#9'F')
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = False
        ShowVertScrollBar = False
        DataSource = DM1.dsSitCta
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
        OnDblClick = dtgMaxMotDblClick
      end
    end
    object StaticText2: TStaticText
      Left = 3
      Top = 4
      Width = 412
      Height = 19
      AutoSize = False
      Caption = '  Maximo Desembolso En Caja'
      Color = 8404992
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
    object PanGrabar: TPanel
      Left = 16
      Top = 161
      Width = 233
      Height = 37
      TabOrder = 3
      Visible = False
      object Label4: TLabel
        Left = 6
        Top = 3
        Width = 37
        Height = 16
        Caption = 'Monto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 6
        Top = 17
        Width = 47
        Height = 16
        Caption = 'Maximo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object dbeMtoOto: TwwDBEdit
        Left = 64
        Top = 6
        Width = 125
        Height = 27
        Cursor = crHandPoint
        BorderStyle = bsNone
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        Frame.Enabled = True
        Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
        ParentFont = False
        TabOrder = 0
        UnboundDataType = wwDefault
        UnboundAlignment = taRightJustify
        WantReturns = False
        WordWrap = False
        OnExit = dbeMtoOtoExit
        OnKeyPress = dbeMtoOtoKeyPress
      end
      object BitSave: TfcShapeBtn
        Left = 197
        Top = 5
        Width = 28
        Height = 26
        Cursor = crHandPoint
        Hint = 'Grabar'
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
        TabOrder = 1
        TabStop = True
        TextOptions.Alignment = taCenter
        TextOptions.VAlignment = vaVCenter
        OnClick = BitSaveClick
      end
    end
  end
  object rdbApeNom: TRadioButton
    Left = 3
    Top = 58
    Width = 118
    Height = 17
    Caption = 'Apellidos y Nombres'
    Enabled = False
    TabOrder = 13
    OnClick = rdbApeNomClick
  end
  object rdbDni: TRadioButton
    Left = 3
    Top = 79
    Width = 113
    Height = 17
    Caption = 'D.N.I.'
    Checked = True
    TabOrder = 14
    TabStop = True
    OnClick = rdbDniClick
  end
  object EdtBusqueda: TEdit
    Left = 131
    Top = 62
    Width = 349
    Height = 28
    CharCase = ecUpperCase
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
  end
  object BitBuscar: TfcShapeBtn
    Left = 497
    Top = 63
    Width = 83
    Height = 26
    Cursor = crHandPoint
    Hint = 'Buscar'
    Caption = 'Buscar'
    Color = clBtnFace
    DitherColor = clWhite
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000C40E0000C40E000000000000000000003B3B58838300
      7777008E8E003737000000006363009A9A00000000546F22584400000000A5A5
      00000000A5A500373700646400FAFA00FFFF006B6B00DADA008B8B00ECEC0087
      8700A2930016B6A100879212616D9E9622707000181800878796000000E1E100
      6F6F009A9A00FFFF0050501D2929533737009F93003B8A9E00D4D4B5C3C32C28
      3573737FFFFFFFFFFFFFFFFFFF636387585800FFFF003B3B149191A19D9D9D46
      464E624A5A00DFDFABABABFFFFFF0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      0000000000229D9DA45F5F5F3A3A3A0000002F22220D8787C8B9B97F7F7F8181
      813C3C3C3D3D3DFFFFFFFFFFFFD3D3D348484C1D1D1D6B6B6B8D8D8D8D8D8D93
      9393B0B0B0483B3BE1E1E1FEFEFEFFFFFFFFFFFF606060FFFFFFFFFFFF2F2F2F
      0000000000003F3F3F8D8D8D8787878787875B5B5B2C2C2CE1E1E1DEDEDEFFFF
      FF9E9E9E000000FFFFFFE9E9E90000000000000000006F6F6F89898985858598
      9898A1A1A13F3F3FECECECE1E1E1FFFFFF9292928C8C8C686868000000000000
      000000585858999999878787838383B9B9B9B0B0B0636363424242D9E8E8FF5B
      5BFFFFFF686868FFFFFF00000000000000000000000048484895959591919100
      0000B9B9B93D3535D5CECEC6C6C67F8E8E6D6D6D807C7CFFFFFF000000000000
      0000000000000000003F3F3F8989899A9A9A00000090DBDB065353FFE2E2DEC4
      C4F0D6D61F3838D3CFCF4848480000000000000000000000004C4C4CC3C3C3F5
      F5F5281F1F87C3C32FB5B500B7B700E8E800B2B22FFFFF7A6262E1E1E1000000
      00000000000000000000000000000000000000000094D0D07EF5F500FFFF00FF
      FF00FFFF1F4A4AFFFFFFFFFFFF26262600000000000000000000000000000000
      0000000000002222225B5B006969006767875757FFFFFFFFFFFFFFFFFFFFFFFF
      878787000000000000000000000000000000E1E1E1FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    NumGlyphs = 0
    Options = [boFocusable]
    ParentClipping = True
    ParentShowHint = False
    RoundRectBias = 25
    ShadeColors.BtnFocus = clNavy
    ShadeStyle = fbsHighlight
    ShowHint = True
    TabOrder = 16
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = BitBuscarClick
  end
  object fcsreirecefe: TfcShapeBtn
    Left = 592
    Top = 500
    Width = 94
    Height = 27
    Cursor = crHandPoint
    Hint = 'Reimprimir'
    Caption = 'Reimprimir'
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
    TabOrder = 17
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = fcsreirecefeClick
  end
  object Timer1: TTimer
    Interval = 30000
    OnTimer = Timer1Timer
    Left = 688
    Top = 360
  end
end
