object fManConAgr: TfManConAgr
  Left = 168
  Top = 296
  BorderStyle = bsDialog
  Caption = 'Agregar un Concepto'
  ClientHeight = 286
  ClientWidth = 401
  Color = 13165023
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  DesignSize = (
    401
    286)
  PixelsPerInch = 96
  TextHeight = 13
  object Label17: TLabel
    Left = 5
    Top = 10
    Width = 55
    Height = 13
    Caption = 'Concepto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label18: TLabel
    Left = 5
    Top = 34
    Width = 68
    Height = 13
    Caption = 'Descripcion'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label19: TLabel
    Left = 5
    Top = 58
    Width = 66
    Height = 13
    Caption = 'Abreviatura'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object bbtnCerrar: TBitBtn
    Left = 298
    Top = 251
    Width = 97
    Height = 27
    Anchors = [akTop, akRight]
    Caption = 'Cerrar'
    ModalResult = 2
    TabOrder = 8
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
      03333377777777777F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F3333333F7F333301111111B10333337F333333737F33330111111111
      0333337F333333337F333301111111110333337F33FFFFF37F3333011EEEEE11
      0333337F377777F37F3333011EEEEE110333337F37FFF7F37F3333011EEEEE11
      0333337F377777337F333301111111110333337F333333337F33330111111111
      0333337FFFFFFFFF7F3333000000000003333377777777777333}
    NumGlyphs = 2
  end
  object BitGrabar: TBitBtn
    Left = 191
    Top = 251
    Width = 97
    Height = 27
    Cursor = crHandPoint
    Hint = 'Grabar'
    Caption = '&Grabar'
    TabOrder = 7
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
  object edCptoId: TEdit
    Left = 76
    Top = 6
    Width = 113
    Height = 21
    CharCase = ecUpperCase
    MaxLength = 15
    TabOrder = 0
    OnKeyPress = FormKeyPress
  end
  object edCptoDes: TEdit
    Left = 76
    Top = 30
    Width = 281
    Height = 21
    MaxLength = 60
    TabOrder = 2
    OnKeyPress = FormKeyPress
  end
  object edCptoAbr: TEdit
    Left = 76
    Top = 54
    Width = 113
    Height = 21
    MaxLength = 15
    TabOrder = 3
    OnKeyPress = FormKeyPress
  end
  object rgCptoInEg: TRadioGroup
    Left = 4
    Top = 80
    Width = 393
    Height = 41
    Caption = 'Ingreso / Egreso'
    Columns = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      '( I )  Ingreso '
      '( E )  Egreso')
    ParentFont = False
    TabOrder = 4
  end
  object chbxActivo: TCheckBox
    Left = 268
    Top = 8
    Width = 129
    Height = 17
    Caption = 'Activar Concepto'
    Checked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    State = cbChecked
    TabOrder = 1
    OnKeyPress = FormKeyPress
  end
  object gbImporte: TGroupBox
    Left = 4
    Top = 121
    Width = 393
    Height = 72
    Caption = 'Importe'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object Label1: TLabel
      Left = 139
      Top = 48
      Width = 43
      Height = 13
      Caption = 'Importe'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 13
      Top = 26
      Width = 46
      Height = 13
      Caption = 'Moneda'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object chbxImpFijo: TCheckBox
      Left = 14
      Top = 47
      Width = 91
      Height = 17
      Caption = 'Importe Fijo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = chbxImpFijoClick
      OnKeyPress = FormKeyPress
    end
    object meImporte: TMaskEdit
      Left = 185
      Top = 46
      Width = 105
      Height = 21
      MaxLength = 15
      TabOrder = 3
      OnExit = meImporteExit
      OnKeyPress = meImporteKeyPress
    end
    object dblcdMonedaId: TwwDBLookupComboDlg
      Left = 62
      Top = 20
      Width = 41
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsQry3
      LookupField = 'TMONID'
      MaxLength = 2
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnChange = dblcdMonedaIdChange
      OnExit = dblcdMonedaIdExit
      OnKeyPress = FormKeyPress
    end
    object meMonedaDes: TMaskEdit
      Left = 109
      Top = 20
      Width = 202
      Height = 21
      CharCase = ecUpperCase
      Color = 15132390
      Enabled = False
      TabOrder = 1
    end
  end
  object gbCuentaContable: TGroupBox
    Left = 4
    Top = 194
    Width = 393
    Height = 49
    Caption = 'Cuenta'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    object dblcdCtaId: TwwDBLookupComboDlg
      Left = 8
      Top = 20
      Width = 97
      Height = 21
      CharCase = ecUpperCase
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsQry4
      LookupField = 'CUENTAID'
      MaxLength = 2
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnExit = dblcdCtaIdExit
      OnKeyPress = FormKeyPress
    end
    object meCtaDes: TMaskEdit
      Left = 111
      Top = 20
      Width = 266
      Height = 21
      CharCase = ecUpperCase
      Color = 15132390
      Enabled = False
      TabOrder = 1
    end
  end
end
