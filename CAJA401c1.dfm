object Fapeextcaj: TFapeextcaj
  Left = 651
  Top = 213
  Width = 543
  Height = 223
  Caption = 'Apertura extraordinaria de caja'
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
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object gbapertura: TGroupBox
    Left = 1
    Top = 1
    Width = 526
    Height = 144
    Caption = ' Apertura extraordinaria de caja '
    TabOrder = 0
    object Label1: TLabel
      Left = 14
      Top = 28
      Width = 103
      Height = 13
      Caption = 'Fecha de transacci'#243'n'
    end
    object Label2: TLabel
      Left = 14
      Top = 56
      Width = 36
      Height = 13
      Caption = 'Usuario'
    end
    object Label3: TLabel
      Left = 120
      Top = 28
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label4: TLabel
      Left = 120
      Top = 56
      Width = 3
      Height = 13
      Caption = ':'
    end
    object Label5: TLabel
      Left = 235
      Top = 28
      Width = 34
      Height = 13
      Caption = 'Origen:'
    end
    object dblcdUsuario: TwwDBLookupComboDlg
      Left = 125
      Top = 54
      Width = 113
      Height = 21
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      TabOrder = 1
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnExit = dblcdUsuarioExit
    end
    object pnlapenomusu: TPanel
      Left = 248
      Top = 53
      Width = 273
      Height = 23
      Enabled = False
      TabOrder = 2
      object edtapenomusu: TEdit
        Left = 1
        Top = 1
        Width = 270
        Height = 21
        TabOrder = 0
      end
    end
    object dbdtfectrans: TwwDBDateTimePicker
      Left = 125
      Top = 26
      Width = 97
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
      OnChange = dbdtfectransChange
      OnExit = dbdtfectransExit
    end
    object rgmotrea: TRadioGroup
      Left = 14
      Top = 80
      Width = 185
      Height = 59
      Caption = ' Motivo de reapertura '
      Items.Strings = (
        'Error del registro'
        'Error por cierre involuntario')
      TabOrder = 3
    end
  end
  object btnGrabar: TBitBtn
    Left = 356
    Top = 151
    Width = 80
    Height = 28
    Caption = 'Grabar'
    Enabled = False
    TabOrder = 1
    OnClick = btnGrabarClick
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
  object btnSalir: TBitBtn
    Left = 442
    Top = 151
    Width = 80
    Height = 28
    Caption = 'Salir'
    TabOrder = 2
    OnClick = btnSalirClick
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
  object DBLkOfiDes: TwwDBLookupCombo
    Left = 272
    Top = 25
    Width = 48
    Height = 23
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'OFDESID'#9'2'#9'Codigo'#9'F'
      'OFDESNOM'#9'25'#9'Descripci'#243'n'#9'F')
    LookupTable = DM1.cdsOfDes
    LookupField = 'OFDESID'
    Options = [loColLines, loRowLines]
    Enabled = False
    ParentFont = False
    TabOrder = 3
    AutoDropDown = False
    ShowButton = True
    PreciseEditRegion = False
    AllowClearKey = False
    OnChange = DBLkOfiDesChange
    OnExit = DBLkOfiDesExit
  end
  object pnlOfiDes: TPanel
    Left = 324
    Top = 25
    Width = 197
    Height = 25
    Caption = 'Panel1'
    Enabled = False
    TabOrder = 4
    object EdtOfiDes: TEdit
      Left = 2
      Top = 1
      Width = 190
      Height = 22
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      OnChange = EdtOfiDesChange
    end
  end
end
