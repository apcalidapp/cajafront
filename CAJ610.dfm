object fMovCaja: TfMovCaja
  Left = 389
  Top = 207
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Movimientos de Caja'
  ClientHeight = 467
  ClientWidth = 767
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
  object lblTit: TLabel
    Left = 148
    Top = 5
    Width = 143
    Height = 16
    Caption = 'Origen de Operaciones '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object lblFecOperacion: TLabel
    Left = 7
    Top = 5
    Width = 123
    Height = 16
    Caption = 'Fecha de Operaci'#243'n'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object lblUsr: TLabel
    Left = 395
    Top = 6
    Width = 71
    Height = 16
    AutoSize = False
    Caption = 'Cajero(a)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object BitSalir: TBitBtn
    Left = 660
    Top = 433
    Width = 101
    Height = 29
    Caption = '&Salir'
    TabOrder = 0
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
  object BitMostrar: TfcShapeBtn
    Left = 631
    Top = 21
    Width = 129
    Height = 27
    Cursor = crHandPoint
    Hint = 'Buscar'
    Caption = 'Mostrar Movimientos'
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
    TabOrder = 1
    TabStop = True
    TextOptions.Alignment = taCenter
    TextOptions.VAlignment = vaVCenter
    OnClick = BitMostrarClick
  end
  object DBLkOfiDes: TwwDBLookupCombo
    Left = 148
    Top = 23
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
    TabOrder = 2
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
    OnChange = DBLkOfiDesChange
  end
  object DBLUsuarios: TwwDBLookupCombo
    Left = 394
    Top = 22
    Width = 147
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    CharCase = ecUpperCase
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'USERID'#9'15'#9'Usuarios'#9'F')
    LookupField = 'USERID'
    Options = [loColLines, loRowLines]
    ParentFont = False
    TabOrder = 3
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
  end
  object Panel1: TPanel
    Left = 6
    Top = 57
    Width = 377
    Height = 347
    TabOrder = 4
    object Label1: TLabel
      Left = 9
      Top = 10
      Width = 69
      Height = 16
      Caption = 'Ingresos  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtgIng: TwwDBGrid
      Left = 4
      Top = 32
      Width = 367
      Height = 309
      DisableThemesInTitle = False
      Selected.Strings = (
        'Id'#9'3'#9'Id'#9#9
        'IdDes'#9'40'#9'Concepto'#9'F'#9
        'Importe'#9'10'#9'Importe'#9#9)
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dsIngresos
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
      ParentFont = False
      TabOrder = 0
      TitleAlignment = taCenter
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
    end
  end
  object Panel2: TPanel
    Left = 389
    Top = 57
    Width = 372
    Height = 347
    TabOrder = 5
    object Label2: TLabel
      Left = 10
      Top = 10
      Width = 67
      Height = 16
      Caption = 'Egresos  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtgEgr: TwwDBGrid
      Left = 4
      Top = 33
      Width = 365
      Height = 308
      DisableThemesInTitle = False
      Selected.Strings = (
        'Id'#9'3'#9'Id'
        'IdDes'#9'40'#9'Concepto'
        'Importe'#9'10'#9'Importe')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = dsEgresos
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'Times New Roman'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
      ParentFont = False
      TabOrder = 0
      TitleAlignment = taCenter
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      TitleLines = 2
      TitleButtons = False
    end
  end
  object DtpFecOpe: TwwDBDateTimePicker
    Left = 6
    Top = 22
    Width = 121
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
    TabOrder = 6
    DisplayFormat = 'DD/MM/YYYY'
    OnChange = DtpFecOpeChange
  end
  object pnlResultado: TPanel
    Left = 273
    Top = 413
    Width = 225
    Height = 49
    TabOrder = 7
    object Label3: TLabel
      Left = 8
      Top = 8
      Width = 75
      Height = 32
      Caption = 'Importes'#13#10'En Caja  :  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblImporte: TLabel
      Left = 80
      Top = 14
      Width = 137
      Height = 25
      Alignment = taRightJustify
      AutoSize = False
      Caption = '0.00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
  end
  object EdtOfiDes: TEdit
    Left = 192
    Top = 23
    Width = 190
    Height = 24
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 8
    OnChange = EdtOfiDesChange
  end
  object dsIngresos: TDataSource
    DataSet = cdsIngresos
    Left = 86
    Top = 145
  end
  object cdsIngresos: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Id'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'IdDes'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Importe'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 102
    Top = 185
    Data = {
      5B0000009619E0BD0100000018000000030000000000030000005B0002496401
      0049000000010005574944544802000200020005496444657301004900000001
      0005574944544802000200140007496D706F72746508000400000000000000}
  end
  object cdsEgresos: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Id'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'IdDes'
        DataType = ftString
        Size = 45
      end
      item
        Name = 'Importe'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 502
    Top = 193
    Data = {
      5B0000009619E0BD0100000018000000030000000000030000005B0002496401
      0049000000010005574944544802000200020005496444657301004900000001
      00055749445448020002002D0007496D706F72746508000400000000000000}
  end
  object dsEgresos: TDataSource
    DataSet = cdsEgresos
    Left = 486
    Top = 153
  end
end
