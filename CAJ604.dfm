object fAperCaja: TfAperCaja
  Left = 452
  Top = 276
  BorderStyle = bsDialog
  Caption = 'Apertura de Operaciones En Caja'
  ClientHeight = 284
  ClientWidth = 427
  Color = 10207162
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
  object GroupBox1: TGroupBox
    Left = 2
    Top = -2
    Width = 415
    Height = 282
    TabOrder = 0
    object lblHorario: TLabel
      Left = 77
      Top = 114
      Width = 218
      Height = 25
      AutoSize = False
      Caption = 'lblHorario'
      Color = 10207162
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -24
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object lblFecha: TLabel
      Left = 77
      Top = 88
      Width = 218
      Height = 25
      AutoSize = False
      Caption = 'lblFecha'
      Color = 10207162
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -21
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object lblOrigen: TLabel
      Left = 11
      Top = 67
      Width = 259
      Height = 22
      AutoSize = False
      Caption = 'lblOrigen'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 9
      Top = 50
      Width = 128
      Height = 13
      AutoSize = False
      Caption = 'Orig'#233'n de Operaciones : '
    end
    object lblCajero: TLabel
      Left = 10
      Top = 27
      Width = 259
      Height = 22
      AutoSize = False
      Caption = 'lblUsuario'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Times New Roman'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 11
      Top = 10
      Width = 57
      Height = 13
      AutoSize = False
      Caption = 'Cajero(a)  :'
    end
    object Label3: TLabel
      Left = 27
      Top = 94
      Width = 39
      Height = 13
      Caption = 'Fecha : '
    end
    object Label4: TLabel
      Left = 29
      Top = 118
      Width = 35
      Height = 13
      Caption = 'Hora  : '
    end
    object BitGrabar: TBitBtn
      Left = 254
      Top = 251
      Width = 76
      Height = 26
      Caption = '&Grabar'
      TabOrder = 0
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
    object BitSalir: TBitBtn
      Left = 334
      Top = 251
      Width = 76
      Height = 26
      Caption = '&Salir'
      TabOrder = 1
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
    object GroupBox2: TGroupBox
      Left = 16
      Top = 144
      Width = 393
      Height = 102
      Caption = ' Datos del '#250'ltimo cierre de caja en este origen de operaciones '
      TabOrder = 2
      object Label5: TLabel
        Left = 8
        Top = 23
        Width = 159
        Height = 13
        Caption = 'Usuario (cajero) que cerro la caja:'
      end
      object Label6: TLabel
        Left = 8
        Top = 50
        Width = 115
        Height = 13
        Caption = 'Fecha de cierre de caja:'
      end
      object Label7: TLabel
        Left = 8
        Top = 76
        Width = 151
        Height = 13
        Caption = 'Monto de devoluci'#243'n a boveda:'
      end
      object lblusuacierre: TLabel
        Left = 172
        Top = 19
        Width = 218
        Height = 25
        AutoSize = False
        Caption = 'lblusuacierre'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Times New Roman'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object lblfechacierre: TLabel
        Left = 172
        Top = 45
        Width = 218
        Height = 25
        AutoSize = False
        Caption = 'lblfechacierre'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Times New Roman'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object lblmontocierre: TLabel
        Left = 172
        Top = 71
        Width = 218
        Height = 25
        AutoSize = False
        Caption = 'lblmontocierre'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = 'Times New Roman'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
    end
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 368
    Top = 16
  end
end
