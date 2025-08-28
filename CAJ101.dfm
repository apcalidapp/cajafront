object fNivAcceso: TfNivAcceso
  Left = 265
  Top = 188
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Niveles de Acceso'
  ClientHeight = 548
  ClientWidth = 706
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
  object lblNivel: TLabel
    Left = 303
    Top = 304
    Width = 59
    Height = 15
    AutoSize = False
    Caption = 'Nivel 1'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'Times New Roman'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object dtgOfiDes: TwwDBGrid
    Left = 3
    Top = 2
    Width = 291
    Height = 543
    Cursor = crHandPoint
    DisableThemesInTitle = False
    Selected.Strings = (
      'OFDESID'#9'3'#9'C'#243'digo'
      'OFDESNOM'#9'25'#9'Origen~De Operaciones'
      'FLGCAJFRONT'#9'1'#9'Tiene~Caja'
      'TIPIMPCAJ'#9'1'#9'Tipo~Impresora'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnRowChanged = dtgOfiDesRowChanged
    FixedCols = 0
    ShowHorzScrollBar = False
    ShowVertScrollBar = False
    DataSource = DM1.dsUSES
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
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
    TitleLines = 2
    TitleButtons = False
    OnDblClick = dtgOfiDesDblClick
  end
  object dtgUsuarios: TwwDBGrid
    Left = 299
    Top = 24
    Width = 395
    Height = 174
    DisableThemesInTitle = False
    Selected.Strings = (
      'USERID'#9'18'#9'Usuario'
      'USERNOM'#9'40'#9'Descripci'#243'n'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    OnRowChanged = dtgUsuariosRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsDLabo
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
  end
  object BitAsignar: TButton
    Left = 301
    Top = 208
    Width = 84
    Height = 20
    Caption = 'Asignar Nivel'
    TabOrder = 2
    OnClick = BitAsignarClick
  end
  object pnlNivel: TPanel
    Left = 301
    Top = 231
    Width = 396
    Height = 41
    Enabled = False
    TabOrder = 3
    object Shape2: TShape
      Left = 80
      Top = 17
      Width = 166
      Height = 19
    end
    object Shape1: TShape
      Left = 6
      Top = 17
      Width = 72
      Height = 19
    end
    object lblUser: TLabel
      Left = 8
      Top = 20
      Width = 67
      Height = 12
      AutoSize = False
      Color = clWindow
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object lblUserNOm: TLabel
      Left = 82
      Top = 20
      Width = 158
      Height = 15
      AutoSize = False
      Color = clWindow
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label1: TLabel
      Left = 6
      Top = 2
      Width = 59
      Height = 15
      AutoSize = False
      Caption = 'Usuario '
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 251
      Top = 2
      Width = 59
      Height = 15
      AutoSize = False
      Caption = 'Nivel'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Panel1: TPanel
      Left = 288
      Top = 15
      Width = 62
      Height = 24
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 0
      object edtDesEqpUsr: TEdit
        Left = 2
        Top = 2
        Width = 57
        Height = 22
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object dblNiveles: TwwDBLookupCombo
      Left = 251
      Top = 16
      Width = 38
      Height = 22
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'CODNIV'#9'3'#9'Codigo'#9'F'
        'DESNIV'#9'5'#9'Descripci'#243'n'#9'F')
      LookupTable = DM1.cdsConsulta
      LookupField = 'CODNIV'
      Options = [loColLines, loRowLines]
      ParentFont = False
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = dblNivelesChange
    end
    object BitGraba: TfcShapeBtn
      Left = 360
      Top = 7
      Width = 30
      Height = 31
      Cursor = crHandPoint
      Hint = 'Grabar'
      Color = 10207162
      DitherColor = clWhite
      Enabled = False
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
      TabOrder = 2
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = BitGrabaClick
    end
  end
  object BitNiv1: TButton
    Left = 433
    Top = 280
    Width = 75
    Height = 23
    Caption = 'Nivel 1'
    TabOrder = 4
    OnClick = BitNiv1Click
  end
  object BitNiv2: TButton
    Left = 513
    Top = 280
    Width = 75
    Height = 23
    Caption = 'Nivel 2'
    TabOrder = 5
    OnClick = BitNiv2Click
  end
  object BitNiv3: TButton
    Left = 593
    Top = 280
    Width = 75
    Height = 23
    Caption = 'Nivel 3'
    TabOrder = 6
    OnClick = BitNiv3Click
  end
  object dtgUserNiv: TwwDBGrid
    Left = 302
    Top = 324
    Width = 394
    Height = 187
    DisableThemesInTitle = False
    Selected.Strings = (
      'USERID'#9'18'#9'Usuario'
      'USERNOM'#9'40'#9'Descripci'#243'n'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsCtasBco
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 7
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
  end
  object BitQuitar: TButton
    Left = 302
    Top = 516
    Width = 69
    Height = 20
    Caption = 'Quitar Nivel'
    TabOrder = 8
    OnClick = BitQuitarClick
  end
  object BitSalir: TBitBtn
    Left = 600
    Top = 516
    Width = 79
    Height = 28
    Cursor = crHandPoint
    Hint = 'Salir'
    Caption = '&Salir'
    TabOrder = 9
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
  object pnlCajImp: TPanel
    Left = 40
    Top = 184
    Width = 233
    Height = 146
    TabOrder = 10
    Visible = False
    object Shape3: TShape
      Left = 3
      Top = 5
      Width = 226
      Height = 114
    end
    object lblOfides: TLabel
      Left = 15
      Top = 14
      Width = 202
      Height = 13
      AutoSize = False
      Caption = 'lblOfides'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnGrabar: TButton
      Left = 120
      Top = 125
      Width = 51
      Height = 17
      Caption = 'Grabar'
      TabOrder = 0
      OnClick = btnGrabarClick
    end
    object btnSalir: TButton
      Left = 177
      Top = 125
      Width = 51
      Height = 17
      Caption = 'Salir'
      TabOrder = 1
      OnClick = btnSalirClick
    end
    object rdbCaja: TRadioGroup
      Left = 13
      Top = 35
      Width = 205
      Height = 32
      Caption = 'Tiene Caja'
      Columns = 2
      Items.Strings = (
        '(S)i'
        '(N)o')
      TabOrder = 2
      OnClick = rdbCajaClick
    end
    object rdbImpresora: TRadioGroup
      Left = 13
      Top = 75
      Width = 205
      Height = 32
      Caption = 'Tipo Impresora'
      Columns = 2
      Items.Strings = (
        '(M)atricial'
        '(L)laser')
      TabOrder = 3
      OnClick = rdbImpresoraClick
    end
  end
  object BitNiv0: TButton
    Left = 348
    Top = 280
    Width = 75
    Height = 23
    Caption = 'Nivel 0'
    TabOrder = 11
    OnClick = BitNiv0Click
  end
end
