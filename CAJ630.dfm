object FEgrxFaltFisico: TFEgrxFaltFisico
  Left = 515
  Top = 331
  Width = 363
  Height = 296
  Caption = 'M'#243'dulo de Caja - Egresos'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 22
    Top = 10
    Width = 235
    Height = 24
    Caption = 'Egreso por Faltante F'#237'sico'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label8: TLabel
    Left = 24
    Top = 54
    Width = 44
    Height = 16
    Caption = 'Fecha :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 24
    Top = 94
    Width = 45
    Height = 16
    Caption = 'Importe'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DtpFecAct: TDateTimePicker
    Left = 75
    Top = 49
    Width = 104
    Height = 24
    CalColors.TextColor = clBtnText
    Date = 37814.561222696760000000
    Time = 37814.561222696760000000
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object edtImporte: TEdit
    Left = 75
    Top = 82
    Width = 149
    Height = 37
    Color = 12975869
    Ctl3D = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -27
    Font.Name = 'Times New Roman'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    Text = '             0.00'
  end
  object BitGrabar: TBitBtn
    Left = 170
    Top = 232
    Width = 75
    Height = 25
    Caption = '&Grabar'
    TabOrder = 2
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
    Left = 267
    Top = 232
    Width = 78
    Height = 25
    Caption = '&Salir'
    TabOrder = 3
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
  object grbObservacion: TGroupBox
    Left = 24
    Top = 133
    Width = 321
    Height = 84
    Caption = 'Observaci'#243'n :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object mObsPag: TMemo
      Left = 9
      Top = 21
      Width = 302
      Height = 52
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 400
      ParentFont = False
      TabOrder = 0
    end
  end
  object edtDocPag: TEdit
    Left = 192
    Top = 49
    Width = 121
    Height = 21
    Enabled = False
    TabOrder = 5
  end
  object RpRecCuo: TppReport
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'B5 ISO'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 1000
    PrinterSetup.mmMarginRight = 0
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 140000
    PrinterSetup.mmPaperWidth = 216000
    PrinterSetup.PaperSize = 157
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_00019_CAJ\' +
      'RecEfeFSC.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    ShowPrintDialog = False
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 104
    Top = 224
    Version = '7.02'
    mmColumnWidth = 203200
    object ppHeaderBand2: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 11642
      mmPrintPosition = 0
      object ppLabel10: TppLabel
        UserName = 'Label1'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel13: TppLabel
        UserName = 'Label3'
        Caption = 'Sistema de Caja - B'#243'veda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 1852
        mmTop = 4763
        mmWidth = 38777
        BandType = 0
      end
      object ppLabel14: TppLabel
        UserName = 'Label2'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 103717
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel15: TppLabel
        UserName = 'Label4'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 103717
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel19: TppLabel
        UserName = 'Label19'
        Caption = '(Copia)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 174361
        mmTop = 7408
        mmWidth = 11906
        BandType = 0
      end
      object DBMonto01: TppLabel
        UserName = 'DBMonto01'
        Caption = 'DBMonto01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5556
        mmLeft = 57679
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
      object DBMonto02: TppLabel
        UserName = 'DBMonto02'
        Caption = 'DBMonto02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 5556
        mmLeft = 159544
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
    end
    object ppDetailBand2: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 103452
      mmPrintPosition = 0
      object ppLabel18: TppLabel
        UserName = 'Label18'
        AutoSize = False
        Caption = 'V.B. CAJA :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 30163
        mmTop = 92869
        mmWidth = 18785
        BandType = 4
      end
      object Documento01: TppLabel
        UserName = 'Documento01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 12700
        mmTop = 265
        mmWidth = 63765
        BandType = 4
      end
      object pplMontosol: TppLabel
        UserName = 'lDocumento1'
        AutoSize = False
        Caption = 'RECIBI DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 6085
        mmWidth = 15346
        BandType = 4
      end
      object Asoapenom01: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 17727
        mmTop = 6085
        mmWidth = 83344
        BandType = 4
      end
      object Usuario01: TppLabel
        UserName = 'Usuario01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 50271
        mmTop = 93134
        mmWidth = 50536
        BandType = 4
      end
      object NumLet01: TppLabel
        UserName = 'NumLet01'
        AutoSize = False
        Caption = 'NumLet01'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 14817
        mmWidth = 96309
        BandType = 4
      end
      object ppLabel16: TppLabel
        UserName = 'Label14'
        AutoSize = False
        Caption = 'V.B. CAJA : '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 133615
        mmTop = 92869
        mmWidth = 17727
        BandType = 4
      end
      object Documento02: TppLabel
        UserName = 'Documento02'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 114036
        mmTop = 0
        mmWidth = 68263
        BandType = 4
      end
      object pplMontosol2: TppLabel
        UserName = 'lMontosol2'
        AutoSize = False
        Caption = 'RECIBI DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 103188
        mmTop = 6085
        mmWidth = 15081
        BandType = 4
      end
      object pplCredid2: TppLabel
        UserName = 'lCredid1'
        AutoSize = False
        Caption = 'LA CANTIDAD DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 103452
        mmTop = 11113
        mmWidth = 30163
        BandType = 4
      end
      object Asoapenom02: TppLabel
        UserName = 'Asoapenom02'
        AutoSize = False
        Caption = 'Asoapenom02'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 119063
        mmTop = 6085
        mmWidth = 84931
        BandType = 4
      end
      object Usuario02: TppLabel
        UserName = 'lUsuario1'
        AutoSize = False
        Caption = 'lUsuario1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 153194
        mmTop = 93134
        mmWidth = 50536
        BandType = 4
      end
      object NumLet02: TppLabel
        UserName = 'lNumLet1'
        AutoSize = False
        Caption = 'lNumLet'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 103452
        mmTop = 14552
        mmWidth = 95250
        BandType = 4
      end
      object lblCopia01: TppLabel
        UserName = 'lblCopia01'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        Visible = False
        mmHeight = 4191
        mmLeft = 35454
        mmTop = 98425
        mmWidth = 19219
        BandType = 4
      end
      object lblCopia02: TppLabel
        UserName = 'Label13'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        Visible = False
        mmHeight = 4191
        mmLeft = 139171
        mmTop = 98425
        mmWidth = 19219
        BandType = 4
      end
      object ppLine3: TppLine
        UserName = 'Line1'
        Weight = 0.750000000000000000
        mmHeight = 794
        mmLeft = 1852
        mmTop = 19315
        mmWidth = 95779
        BandType = 4
      end
      object ppLine4: TppLine
        UserName = 'Line2'
        Weight = 0.750000000000000000
        mmHeight = 1058
        mmLeft = 103452
        mmTop = 19050
        mmWidth = 94986
        BandType = 4
      end
      object ppLabel17: TppLabel
        UserName = 'Label5'
        AutoSize = False
        Caption = 'LA CANTIDAD DE :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 1852
        mmTop = 10848
        mmWidth = 30163
        BandType = 4
      end
      object mTexto01: TppMemo
        UserName = 'mTexto01'
        Caption = 'mTexto01'
        CharWrap = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 62177
        mmLeft = 1852
        mmTop = 25135
        mmWidth = 100542
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object mTexto02: TppMemo
        UserName = 'mTexto02'
        Caption = 'mTexto01'
        CharWrap = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 62177
        mmLeft = 103188
        mmTop = 25135
        mmWidth = 100542
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppLabel20: TppLabel
        UserName = 'Label7'
        Caption = 'POR CONCEPTO DE : DEVOLUCION AL FONDO SOLIDARIO DE CONTINGENCIA'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2910
        mmLeft = 1852
        mmTop = 20902
        mmWidth = 95779
        BandType = 4
      end
      object ppLabel21: TppLabel
        UserName = 'Label8'
        Caption = 'POR CONCEPTO DE : DEVOLUCION AL FONDO SOLIDARIO DE CONTINGENCIA'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2910
        mmLeft = 103452
        mmTop = 20902
        mmWidth = 95250
        BandType = 4
      end
    end
    object ppFooterBand2: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 9790
      mmPrintPosition = 0
      object Fecha01: TppLabel
        UserName = 'Fecha01'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 6615
        mmTop = 0
        mmWidth = 96309
        BandType = 8
      end
      object Fecha02: TppLabel
        UserName = 'lFecha1'
        AutoSize = False
        Caption = 'lFecha1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 109802
        mmTop = 265
        mmWidth = 96309
        BandType = 8
      end
    end
  end
end
