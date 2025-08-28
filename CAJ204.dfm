object FEditaPago: TFEditaPago
  Left = 568
  Top = 113
  BorderStyle = bsDialog
  Caption = 'Registrar Datos'
  ClientHeight = 531
  ClientWidth = 534
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 7
    Top = 4
    Width = 520
    Height = 135
    Enabled = False
    TabOrder = 0
    object Label1: TLabel
      Left = 19
      Top = 16
      Width = 49
      Height = 13
      Caption = 'Docente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 19
      Top = 40
      Width = 23
      Height = 13
      Caption = 'DNI'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 19
      Top = 64
      Width = 120
      Height = 13
      Caption = 'Instituci'#243'n financiera'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 19
      Top = 88
      Width = 59
      Height = 13
      Caption = 'N'#176' Cr'#233'dito'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 19
      Top = 112
      Width = 77
      Height = 13
      Caption = 'Monto Deuda'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object meDoc: TMaskEdit
      Left = 154
      Top = 8
      Width = 315
      Height = 21
      Color = 15066597
      TabOrder = 0
      Text = 'meDoc'
    end
    object meDNI: TMaskEdit
      Left = 154
      Top = 32
      Width = 121
      Height = 21
      Color = 15066597
      TabOrder = 1
      Text = 'MaskEdit1'
    end
    object meBanco: TMaskEdit
      Left = 154
      Top = 56
      Width = 315
      Height = 21
      Color = 15066597
      TabOrder = 2
      Text = 'MaskEdit1'
    end
    object meCre: TMaskEdit
      Left = 154
      Top = 80
      Width = 179
      Height = 21
      Color = 15066597
      TabOrder = 3
      Text = 'MaskEdit1'
    end
    object meMonto: TMaskEdit
      Left = 154
      Top = 104
      Width = 121
      Height = 21
      Color = 15066597
      TabOrder = 4
      Text = 'MaskEdit1'
    end
  end
  object pnlReg: TPanel
    Left = 7
    Top = 144
    Width = 520
    Height = 350
    TabOrder = 1
    object Label10: TLabel
      Left = 18
      Top = 278
      Width = 76
      Height = 13
      Caption = 'Observaci'#243'n:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object mObsPag: TMemo
      Left = 100
      Top = 277
      Width = 410
      Height = 67
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 250
      ParentFont = False
      TabOrder = 3
    end
    object rgPago: TRadioGroup
      Left = 11
      Top = 5
      Width = 154
      Height = 68
      Caption = 'Pago'
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Items.Strings = (
        'Si'
        'No')
      ParentFont = False
      TabOrder = 0
      OnClick = rgPagoClick
    end
    object pnlPago: TPanel
      Left = 183
      Top = 7
      Width = 328
      Height = 213
      Enabled = False
      TabOrder = 1
      object Label16: TLabel
        Left = 23
        Top = 16
        Width = 158
        Height = 13
        Caption = 'Pagado a Entidad Finaciera'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label6: TLabel
        Left = 23
        Top = 159
        Width = 75
        Height = 13
        Caption = 'Comprobante'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 23
        Top = 188
        Width = 87
        Height = 13
        Caption = 'Fecha de Pago'
        Color = clBtnFace
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label7: TLabel
        Left = 23
        Top = 48
        Width = 192
        Height = 13
        Caption = 'Excedente entregado al Docente '
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label9: TLabel
        Left = 130
        Top = 124
        Width = 77
        Height = 13
        Caption = 'Total Pagado'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Bevel1: TBevel
        Left = 215
        Top = 105
        Width = 103
        Height = 3
      end
      object sbRegSaldo: TSpeedButton
        Left = 1
        Top = 46
        Width = 20
        Height = 17
        Hint = 'Excedente entregado al docente'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333FF3333333333333003333
          3333333333773FF3333333333309003333333333337F773FF333333333099900
          33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
          99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
          33333333337F3F77333333333309003333333333337F77333333333333003333
          3333333333773333333333333333333333333333333333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = sbRegSaldoClick
      end
      object Label11: TLabel
        Left = 23
        Top = 85
        Width = 177
        Height = 13
        Caption = 'Excedente retornado a Boveda'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object lblMax: TLabel
        Left = 76
        Top = 62
        Width = 60
        Height = 12
        Caption = '( Hasta 3500 )'
        Color = clBtnFace
        Font.Charset = ANSI_CHARSET
        Font.Color = clRed
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object EdtMonto: TEdit
        Left = 219
        Top = 115
        Width = 95
        Height = 28
        Color = 15066597
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
        Text = '0.00'
        OnKeyPress = EdtMontoKeyPress
      end
      object EdtComprob: TEdit
        Left = 219
        Top = 154
        Width = 82
        Height = 24
        CharCase = ecUpperCase
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        MaxLength = 10
        ParentFont = False
        TabOrder = 3
      end
      object dtpFecha: TwwDBDateTimePicker
        Left = 219
        Top = 183
        Width = 100
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ShowButton = True
        TabOrder = 4
        DisplayFormat = 'DD/MM/YYYY'
      end
      object edtPagoEfe: TEdit
        Left = 219
        Top = 40
        Width = 95
        Height = 28
        Color = 15066597
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = '0.00'
        OnKeyPress = EdtMontoKeyPress
      end
      object edtPagoEnt: TEdit
        Left = 219
        Top = 6
        Width = 95
        Height = 28
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        TabOrder = 0
        Text = '0.00'
        OnExit = edtPagoEntExit
        OnKeyPress = EdtMontoKeyPress
      end
      object edtDevBov: TEdit
        Left = 219
        Top = 73
        Width = 95
        Height = 28
        Color = 15066597
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        MaxLength = 8
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
        Text = '0.00'
      end
    end
    object pnlMotivo: TPanel
      Left = 11
      Top = 226
      Width = 500
      Height = 42
      Enabled = False
      TabOrder = 2
      object Label8: TLabel
        Left = 7
        Top = 14
        Width = 114
        Height = 13
        Caption = 'Motivo de No Pago:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dblcMotivo: TwwDBLookupComboDlg
        Left = 132
        Top = 9
        Width = 45
        Height = 25
        Cursor = crHandPoint
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Motivo de Rechazo'
        MaxWidth = 0
        MaxHeight = 209
        Selected.Strings = (
          'COD_REP'#9'5'#9'C'#243'digo'#9'F'
          'NOM_REP'#9'60'#9'Apellidos y Nombres'#9'F'
          'DPTODES'#9'30'#9'Departamento'#9'F'
          'CIUDDES'#9'30'#9'Ciudad'#9'F')
        LookupTable = cdsMotRec
        LookupField = 'MOTNOPAGCOD'
        MaxLength = 5
        ParentFont = False
        TabOrder = 0
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = True
        OnExit = dblcMotivoExit
      end
      object edtMotRec: TMaskEdit
        Left = 179
        Top = 9
        Width = 307
        Height = 23
        Color = 15066597
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
    object cbPorExcepcion: TCheckBox
      Left = 12
      Top = 90
      Width = 165
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Excedente por Excepci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = cbPorExcepcionClick
    end
  end
  object BitSalir: TBitBtn
    Left = 436
    Top = 498
    Width = 90
    Height = 26
    Caption = '&Salir'
    TabOrder = 2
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
  object BitGrabar: TBitBtn
    Left = 338
    Top = 498
    Width = 90
    Height = 26
    Caption = '&Grabar'
    TabOrder = 3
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
  object cdsMotRec: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReporte'
    RemoteServer = DM1.DCOM1
    ValidateWithMask = True
    Left = 160
    Top = 403
  end
  object dsMotRec: TwwDataSource
    DataSet = cdsMotRec
    Left = 200
    Top = 403
  end
end
