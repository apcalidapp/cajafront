object fDetPagos: TfDetPagos
  Left = 322
  Top = 395
  BorderStyle = bsDialog
  Caption = 'Detalles de Pagos'
  ClientHeight = 208
  ClientWidth = 610
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 2
    Top = -3
    Width = 605
    Height = 207
    Color = 10207162
    ParentColor = False
    TabOrder = 0
    object BitSalir: TBitBtn
      Left = 501
      Top = 172
      Width = 100
      Height = 29
      Cursor = crHandPoint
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
    object dtgDetPag: TwwDBGrid
      Left = 7
      Top = 15
      Width = 594
      Height = 147
      Cursor = crHandPoint
      DisableThemesInTitle = False
      Selected.Strings = (
        'CREFPAG'#9'11'#9'Fec.Pago'
        'TMONID'#9'5'#9'Mon.'
        'CREMTOCUO'#9'12'#9'Monto Cuota'
        'CREMTOCOB'#9'12'#9'Importe'
        'FORPAGABR'#9'10'#9'Frm.Pago'
        'CREDOCPAG'#9'14'#9'Documento'
        'CREESTADO'#9'20'#9'Estado'#9'F')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      DataSource = DM1.dsDLabo
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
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
      OnDblClick = dtgDetPagDblClick
      object dtgDetPagIButton: TwwIButton
        Left = 0
        Top = 0
        Width = 30
        Height = 27
        Cursor = crHandPoint
        AllowAllUp = True
        Enabled = False
        Glyph.Data = {
          96010000424D9601000000000000760000002800000018000000180000000100
          0400000000002001000000000000000000001000000000000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333333333333333333333333333333B3333333B333333
          B33333333B333333B33333333BB33888BB8888BB3333333333B00000000000B3
          333333333330FFFFFFFFF083333333333330FFFFFFFFF083333333333330FFFF
          FFFFF083333333333330FFFFFFFFF083333333333330FFFFFFFFF08333333333
          3BB0FFFFFFFFF0833333333BB330FFFFFFFFF0BB333333333330FFFFFF777033
          BB3333333330FFFFF0000033333333333330FFFFF0FF0333333333333330FFFF
          F0F0B333333333333330FFFFF003BB333333333333B0000000333BB333333333
          3BB33333BB3333BB33333333B3333333B3333333B33333333333333333333333
          3333333333333333333333333333333333333333333333333333}
        OnClick = dtgDetPagIButtonClick
      end
    end
    object BitPrint: TBitBtn
      Left = 359
      Top = 172
      Width = 100
      Height = 29
      Cursor = crHandPoint
      Hint = 'Imprimir'
      Caption = 'Imprimir'
      TabOrder = 2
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
    object BitAnular: TBitBtn
      Left = 252
      Top = 172
      Width = 100
      Height = 29
      Cursor = crHandPoint
      Hint = 'Anular'
      Caption = 'Anular'
      TabOrder = 3
      OnClick = BitAnularClick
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
    end
  end
  object RpRecCuo: TppReport
    AutoStop = False
    DataPipeline = ppdbCuotas
    PassSetting = psTwoPass
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Custom'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 10000
    PrinterSetup.mmMarginLeft = 1000
    PrinterSetup.mmMarginRight = 0
    PrinterSetup.mmMarginTop = 5000
    PrinterSetup.mmPaperHeight = 140000
    PrinterSetup.mmPaperWidth = 216000
    PrinterSetup.PaperSize = 256
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\Fuentes_Finale' +
      's_201201\RecEfeNuevo.rtm'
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
    Left = 152
    Top = 160
    Version = '7.02'
    mmColumnWidth = 203200
    DataPipelineName = 'ppdbCuotas'
    object ppHeaderBand2: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 13229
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
        mmLeft = 109009
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel15: TppLabel
        UserName = 'Label4'
        Caption = 'Sistema de Caja - B'#243'veda'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 109009
        mmTop = 4763
        mmWidth = 38777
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
        mmLeft = 179652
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
        mmLeft = 164836
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        VarType = vtPageSetDesc
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 8996
        mmWidth = 19262
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtPageSetDesc
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 109009
        mmTop = 8996
        mmWidth = 19262
        BandType = 0
      end
    end
    object ppDetailBand2: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 105304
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
        mmTop = 95250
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
        mmTop = 95250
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
        mmTop = 14552
        mmWidth = 94192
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
        mmLeft = 138907
        mmTop = 95250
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
        mmLeft = 119327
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
        mmLeft = 108479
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
        mmLeft = 108744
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
        mmLeft = 124354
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
        mmLeft = 158486
        mmTop = 95250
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
        mmLeft = 108744
        mmTop = 14552
        mmWidth = 90223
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
        mmTop = 100542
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
        mmLeft = 144463
        mmTop = 100542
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
        mmLeft = 108744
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
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 6615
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
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 6615
        mmLeft = 108744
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
        Caption = 'POR CONCEPTO DE : PAGO DE CUOTAS (En Nuevos Soles)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2910
        mmLeft = 1852
        mmTop = 20902
        mmWidth = 71173
        BandType = 4
      end
      object ppLabel21: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = 'POR CONCEPTO DE : PAGO DE CUOTAS (En Nuevos Soles)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        mmHeight = 2910
        mmLeft = 108744
        mmTop = 20902
        mmWidth = 72761
        BandType = 4
      end
      object ppDBMemo1: TppDBMemo
        UserName = 'DBMemo1'
        CharWrap = False
        DataField = 'CUOTAS'
        DataPipeline = ppdbCuotas
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbCuotas'
        mmHeight = 63236
        mmLeft = 1852
        mmTop = 31750
        mmWidth = 100542
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppDBMemo2: TppDBMemo
        UserName = 'DBMemo2'
        CharWrap = False
        DataField = 'CUOTAS'
        DataPipeline = ppdbCuotas
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbCuotas'
        mmHeight = 62706
        mmLeft = 108744
        mmTop = 31750
        mmWidth = 100542
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object pplFecPag: TppLabel
        UserName = 'Label9'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 6879
        mmTop = 100542
        mmWidth = 80169
        BandType = 4
      end
      object pplFecPag1: TppLabel
        UserName = 'Label10'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 113506
        mmTop = 100542
        mmWidth = 80169
        BandType = 4
      end
      object mCopia: TppMemo
        UserName = 'mCopia'
        Caption = 'mCopia'
        CharWrap = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clGray
        Font.Name = 'Arial Black'
        Font.Size = 14
        Font.Style = [fsBold]
        Lines.Strings = (
          '                                                        O'
          '                                                    B'
          '                                                I'
          '                                            C'
          '                                        E'
          '                                    R '
          '                                '
          '                            E '
          '                        D'
          '                    '
          '                A'
          '            I '
          '        P'
          '    O '
          'C ')
        Transparent = True
        Visible = False
        mmHeight = 105040
        mmLeft = 0
        mmTop = 0
        mmWidth = 102923
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object mCopia1: TppMemo
        UserName = 'mCopia1'
        Caption = 'mCopia'
        CharWrap = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Name = 'Arial Black'
        Font.Size = 14
        Font.Style = [fsBold]
        Lines.Strings = (
          '                                                        O'
          '                                                    B'
          '                                                I'
          '                                            C'
          '                                        E'
          '                                    R '
          '                                '
          '                            E '
          '                        D'
          '                    '
          '                A'
          '            I'
          '        P'
          '    O'
          'C')
        Transparent = True
        Visible = False
        mmHeight = 106627
        mmLeft = 108479
        mmTop = 0
        mmWidth = 101336
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
    end
    object ppFooterBand2: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 5027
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
        mmLeft = 6879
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
        mmLeft = 113506
        mmTop = 265
        mmWidth = 96309
        BandType = 8
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppdbCuotas: TppDBPipeline
    UserName = 'dbCuotas'
    Left = 194
    Top = 157
  end
end
