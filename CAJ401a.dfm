object fPagEfe: TfPagEfe
  Left = 413
  Top = 309
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Efectua Desembolso'
  ClientHeight = 312
  ClientWidth = 643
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
  object pnlDesEfe: TPanel
    Left = 1
    Top = 0
    Width = 641
    Height = 310
    Color = 10207162
    TabOrder = 0
    object Panel1: TPanel
      Left = 2
      Top = 4
      Width = 154
      Height = 190
      Cursor = crHandPoint
      Color = 10207162
      TabOrder = 0
      object bFirma: TBevel
        Left = 4
        Top = 137
        Width = 146
        Height = 48
      end
      object ImaFirma: TImage
        Left = 9
        Top = 139
        Width = 137
        Height = 42
        Cursor = crHandPoint
        Stretch = True
        OnDblClick = ImaFirmaDblClick
      end
      object bFoto: TBevel
        Left = 4
        Top = 8
        Width = 146
        Height = 123
        Cursor = crHandPoint
      end
      object ImagAso: TImage
        Left = 9
        Top = 11
        Width = 137
        Height = 117
        Cursor = crHandPoint
        Stretch = True
        OnDblClick = ImagAsoDblClick
      end
    end
    object gbDesembolso: TGroupBox
      Left = 160
      Top = 1
      Width = 477
      Height = 270
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Label1: TLabel
        Left = 107
        Top = 107
        Width = 83
        Height = 16
        Caption = 'Cod.Modular  '
      end
      object Label2: TLabel
        Left = 147
        Top = 63
        Width = 113
        Height = 16
        Caption = 'Apellido/Nombres '
      end
      object Label3: TLabel
        Left = 6
        Top = 64
        Width = 58
        Height = 16
        Caption = 'Situaci'#243'n '
      end
      object Label4: TLabel
        Left = 206
        Top = 40
        Width = 97
        Height = 16
        Caption = 'Desembolso  S/'
      end
      object lblEstDesembolso: TLabel
        Left = 7
        Top = 13
        Width = 231
        Height = 20
        Caption = 'ESTADO DE DESEMBOLSO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 6
        Top = 106
        Width = 32
        Height = 16
        Caption = 'D.N.I.'
      end
      object Label6: TLabel
        Left = 6
        Top = 148
        Width = 63
        Height = 16
        Caption = 'Direcci'#243'n  '
      end
      object Label7: TLabel
        Left = 220
        Top = 106
        Width = 64
        Height = 16
        Caption = 'Telefono 1'
      end
      object Label8: TLabel
        Left = 346
        Top = 106
        Width = 64
        Height = 16
        Caption = 'Telefono 2'
      end
      object dbeCodMod: TwwDBEdit
        Left = 107
        Top = 122
        Width = 96
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object dbeEstado: TwwDBEdit
        Left = 6
        Top = 80
        Width = 33
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object dbeApeNom: TwwDBEdit
        Left = 147
        Top = 80
        Width = 321
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 2
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object dbeDesembolso: TwwDBEdit
        Left = 314
        Top = 30
        Width = 154
        Height = 35
        Color = clWhite
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 3
        UnboundDataType = wwDefault
        UnboundAlignment = taRightJustify
        WantReturns = False
        WordWrap = False
      end
      object edtEstado: TEdit
        Left = 41
        Top = 80
        Width = 102
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 4
      end
      object wEdtDni: TwwDBEdit
        Left = 6
        Top = 122
        Width = 88
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 5
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object dbeTelf1: TwwDBEdit
        Left = 222
        Top = 122
        Width = 112
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 6
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object dbeTelf2: TwwDBEdit
        Left = 346
        Top = 122
        Width = 119
        Height = 22
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 7
        UnboundDataType = wwDefault
        WantReturns = False
        WordWrap = False
      end
      object mDirAso: TMemo
        Left = 6
        Top = 164
        Width = 459
        Height = 65
        BevelInner = bvLowered
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Lines.Strings = (
          '')
        ParentFont = False
        TabOrder = 8
      end
      object pnlRedondeo: TPanel
        Left = 125
        Top = 230
        Width = 345
        Height = 37
        Color = 10207162
        Enabled = False
        TabOrder = 9
        Visible = False
        object Label9: TLabel
          Left = 9
          Top = 12
          Width = 167
          Height = 16
          Alignment = taRightJustify
          Caption = 'Desembolso c/redondeo S/'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object dbeDesembolsoRed: TwwDBEdit
          Left = 186
          Top = 5
          Width = 154
          Height = 28
          Color = clWhite
          Ctl3D = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -19
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 0
          UnboundDataType = wwDefault
          UnboundAlignment = taRightJustify
          WantReturns = False
          WordWrap = False
        end
      end
    end
    object z2bbtnAcepta: TfcShapeBtn
      Left = 328
      Top = 277
      Width = 180
      Height = 28
      Cursor = crHandPoint
      Hint = 'Grabar Desembolso'
      Caption = 'Confirma Desembolso'
      Color = clBtnFace
      DitherColor = clWhite
      Enabled = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E000000000000000000007C7C7C303030
        3636363636363636363636363636363636363636363636363636363636363636
        36363636323232707070828282D9D9D9D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D0
        D0D0D2D9D9D0D0D0D2D2D2D2D2D2D2D2D2D2D2D2E1E1E1333333808080CACACA
        C4C4C4C4C4C4C4C4C4C4C4C4C2C2C2D8E2E2C77B7BD8E2E2C2C2C2C4C4C4C4C4
        C4C4C4C4D2D2D2373737808080CACACAC4C4C4C4C4C4C4C4C4C4C4C4C0C6C6E7
        D8D86B0000E3D1D1BEC1C1C4C4C4C4C4C4C4C4C4D2D2D2373737808080CACACA
        D2D2D2CACACACACACAC5CCCCE9DADA730000820000A03131F4FFFFC0C0C0C4C4
        C4C4C4C4D2D2D2373737808080D9D9D91414147979796F7373AB99997800007A
        0000878484780000CF8F8FC2CCCCC4C4C4C4C4C4D2D2D2373737808080D2D2D2
        7A7A7AFFFFFFF3FEFE8200006D0000FEF0F07A8686958383710000E5D3D3C0C3
        C3C4C4C4D2D2D2373737808080D2D2D2727272FFFFFFE3E3E3EEFCFCEDCFCFFF
        FFFF707070D5DDDD8A77779E1919E1F7F7C0C0C0D2D2D2373737808080D2D2D2
        747474ECECECB8B8B8BCBCBCB8BBBBEAEAEA747474CACACACFD5D5876F6F9C12
        12E1F3F3D0D0D0373737808080D2D2D2727272FFFFFFE3E3E3E5E5E5F3F3F3FF
        FFFF7C7C7CCACACAC4C4C4CDD4D49E83839A4444D5DDDD373737808080D2D2D2
        727272FFFFFFE3E3E3F5F5F52E2E2E3A3A3A060606D4D4D4C4C4C4C4C4C4C9D0
        D0B18A8AD4D7D7373737808080D2D2D2747474EAEAEAB5B5B5C1C1C1707070CF
        CFCF929292C8C8C8C4C4C4C4C4C4C4C4C4C5C8C8D2D2D2373737808080D2D2D2
        747474FFFFFFFFFFFFFFFFFF121212909090CECECEC4C4C4C4C4C4C4C4C4C4C4
        C4C4C4C4D2D2D2373737808080DDDDDD5353534F4F4F4F4F4F494949A1A1A1D5
        D5D5CACACACACACACACACACACACACACACACACACAD9D9D93131317878786F6F6F
        7B7B7B7B7B7B7B7B7B7B7B7B7575756F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F6F
        6F6F6F6F7171716A6A6AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      NumGlyphs = 0
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeColors.BtnFocus = clNavy
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 2
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = z2bbtnAceptaClick
    end
    object z2bbtnSalir: TfcShapeBtn
      Left = 522
      Top = 277
      Width = 100
      Height = 28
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
      TabOrder = 3
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = z2bbtnSalirClick
    end
    object z2bbtnImprime: TfcShapeBtn
      Left = 207
      Top = 277
      Width = 112
      Height = 28
      Cursor = crHandPoint
      Hint = 'Imprimir'
      Caption = 'Comprobante'
      Color = clBtnFace
      DitherColor = clWhite
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0003377777777777777308888888888888807F33333333333337088888888888
        88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
        8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
        8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 4
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = z2bbtnImprimeClick
    end
  end
  object ppdComEfe: TppDBPipeline
    DataSource = DM1.dsProvin
    UserName = 'dComEfe'
    Left = 40
    Top = 200
  end
  object ppRepEfe: TppReport
    AutoStop = False
    DataPipeline = ppdComEfe
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = '16K 184 x 260 mm'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 5000
    PrinterSetup.mmMarginRight = 5000
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 140000
    PrinterSetup.mmPaperWidth = 216000
    PrinterSetup.PaperSize = 256
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_201104_CAJ' +
      '\SRC_201104_CAJ\RecEfe.rtm'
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
    Left = 64
    Top = 200
    Version = '7.02'
    mmColumnWidth = 203200
    DataPipelineName = 'ppdComEfe'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 13494
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        UserName = 'Label1'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 1588
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 1588
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 112184
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 112184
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
        mmLeft = 184415
        mmTop = 8996
        mmWidth = 11906
        BandType = 0
      end
      object ppLbl01: TppLabel
        UserName = 'Lbl01'
        AutoSize = False
        Caption = '15:20'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 8996
        mmWidth = 56621
        BandType = 0
      end
      object ppLbl02: TppLabel
        UserName = 'Lbl02'
        AutoSize = False
        Caption = '15:20'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 112184
        mmTop = 9260
        mmWidth = 57415
        BandType = 0
      end
      object ppDBMonto01: TppLabel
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
        mmLeft = 57415
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
      object ppDBMonto02: TppLabel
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
        mmLeft = 168011
        mmTop = 1323
        mmWidth = 26723
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 98954
      mmPrintPosition = 0
      object ppLDESC1A: TppLabel
        UserName = 'LDESC1A'
        AutoSize = False
        Caption = 'por el pr'#233'stamo N'#170' '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 13758
        mmWidth = 24077
        BandType = 4
      end
      object ppLDESC2A: TppLabel
        UserName = 'LDESC2A'
        AutoSize = False
        Caption = 'aprobado con fecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 48948
        mmTop = 13758
        mmWidth = 26670
        BandType = 4
      end
      object ppLabel13: TppLabel
        UserName = 'Label12'
        AutoSize = False
        Caption = '--------------------------------------------'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 14552
        mmTop = 36248
        mmWidth = 43180
        BandType = 4
      end
      object ppLabel15: TppLabel
        UserName = 'Label15'
        AutoSize = False
        Caption = 'D.N.I./L.E.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 50536
        mmWidth = 19050
        BandType = 4
      end
      object ppLabel18: TppLabel
        UserName = 'Label18'
        AutoSize = False
        Caption = 'V.B. CAJA ...............................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 39158
        mmTop = 86784
        mmWidth = 40746
        BandType = 4
      end
      object pplDocumento: TppLabel
        UserName = 'lDocumento'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 12171
        mmTop = 265
        mmWidth = 63765
        BandType = 4
      end
      object pplMontosol: TppLabel
        UserName = 'lDocumento1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 5027
        mmWidth = 94456
        BandType = 4
      end
      object pplCrefotorg: TppLabel
        UserName = 'lCrefotorg'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 76465
        mmTop = 13758
        mmWidth = 20108
        BandType = 4
      end
      object pplCredid: TppLabel
        UserName = 'lCredid'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 25400
        mmTop = 13758
        mmWidth = 23072
        BandType = 4
      end
      object pplAsoapenom: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 529
        mmTop = 42863
        mmWidth = 89429
        BandType = 4
      end
      object pplAsodni: TppLabel
        UserName = 'lAsodni'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 22490
        mmTop = 50536
        mmWidth = 28840
        BandType = 4
      end
      object pplUsuario: TppLabel
        UserName = 'lUsuario'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 54240
        mmTop = 91811
        mmWidth = 31221
        BandType = 4
      end
      object pplNumLet: TppLabel
        UserName = 'lNumLet'
        AutoSize = False
        Caption = 'lNumLet'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 9525
        mmWidth = 94192
        BandType = 4
      end
      object ppLDESC1B: TppLabel
        UserName = 'LDESC1B'
        AutoSize = False
        Caption = 'por el pr'#233'stamo N'#170' '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 111654
        mmTop = 13758
        mmWidth = 24077
        BandType = 4
      end
      object ppLDESC2B: TppLabel
        UserName = 'Label101'
        AutoSize = False
        Caption = 'aprobado con fecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 159544
        mmTop = 13758
        mmWidth = 26723
        BandType = 4
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        AutoSize = False
        Caption = '--------------------------------------------'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 124090
        mmTop = 36248
        mmWidth = 43180
        BandType = 4
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = 'D.N.I./L.E.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 112184
        mmTop = 50536
        mmWidth = 19050
        BandType = 4
      end
      object ppLabel14: TppLabel
        UserName = 'Label14'
        AutoSize = False
        Caption = 'V.B. CAJA ...............................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 149490
        mmTop = 86784
        mmWidth = 40481
        BandType = 4
      end
      object pplDocumento2: TppLabel
        UserName = 'lDocumento2'
        AutoSize = False
        Caption = 'lDocumento2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 122502
        mmTop = 0
        mmWidth = 68263
        BandType = 4
      end
      object pplMontosol2: TppLabel
        UserName = 'lMontosol2'
        AutoSize = False
        Caption = 'lMontosol2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 111654
        mmTop = 5027
        mmWidth = 90752
        BandType = 4
      end
      object pplCrefotorg2: TppLabel
        UserName = 'lCrefotorg1'
        AutoSize = False
        Caption = 'lCrefotorg1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 187061
        mmTop = 13758
        mmWidth = 13970
        BandType = 4
      end
      object pplCredid2: TppLabel
        UserName = 'lCredid1'
        AutoSize = False
        Caption = 'lCredid1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 136525
        mmTop = 13758
        mmWidth = 22225
        BandType = 4
      end
      object pplAsoapenom2: TppLabel
        UserName = 'lAsoapenom2'
        AutoSize = False
        Caption = 'lAsoapenom2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 111125
        mmTop = 42863
        mmWidth = 86519
        BandType = 4
      end
      object pplAsodni2: TppLabel
        UserName = 'lAsodni1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 133350
        mmTop = 50536
        mmWidth = 24077
        BandType = 4
      end
      object pplUsuario2: TppLabel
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
        mmLeft = 163513
        mmTop = 91811
        mmWidth = 32015
        BandType = 4
      end
      object pplNumLet2: TppLabel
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
        mmLeft = 111654
        mmTop = 9525
        mmWidth = 90223
        BandType = 4
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        AutoSize = False
        Caption = 'Direcci'#243'n'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 58738
        mmWidth = 19050
        BandType = 4
      end
      object ppLabel6: TppLabel
        UserName = 'Label9'
        AutoSize = False
        Caption = 'Direcci'#243'n'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 112184
        mmTop = 58738
        mmWidth = 19050
        BandType = 4
      end
      object ppLabel9: TppLabel
        UserName = 'Label10'
        AutoSize = False
        Caption = 'Tel'#233'fono'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 74083
        mmWidth = 18785
        BandType = 4
      end
      object ppLabel10: TppLabel
        UserName = 'Label102'
        AutoSize = False
        Caption = 'Tel'#233'fono'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 112184
        mmTop = 73819
        mmWidth = 19050
        BandType = 4
      end
      object ppLabel20: TppLabel
        UserName = 'lAsodni2'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 22490
        mmTop = 75142
        mmWidth = 43392
        BandType = 4
      end
      object ppLabel21: TppLabel
        UserName = 'Label21'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 133350
        mmTop = 74877
        mmWidth = 43392
        BandType = 4
      end
      object ppLabel22: TppLabel
        UserName = 'Label22'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 22490
        mmTop = 59531
        mmWidth = 50536
        BandType = 4
      end
      object ppLabel23: TppLabel
        UserName = 'Label23'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 22490
        mmTop = 67204
        mmWidth = 49742
        BandType = 4
      end
      object ppLabel24: TppLabel
        UserName = 'Label24'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 133350
        mmTop = 59531
        mmWidth = 48000
        BandType = 4
      end
      object ppLabel25: TppLabel
        UserName = 'Label25'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 133350
        mmTop = 67204
        mmWidth = 48000
        BandType = 4
      end
      object ppLabel26: TppLabel
        UserName = 'Label103'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 20108
        mmTop = 74083
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel27: TppLabel
        UserName = 'Label27'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 20373
        mmTop = 58738
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel28: TppLabel
        UserName = 'Label28'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 20373
        mmTop = 50536
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel31: TppLabel
        UserName = 'Label31'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 131234
        mmTop = 74083
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel32: TppLabel
        UserName = 'Label32'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 131498
        mmTop = 58738
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel33: TppLabel
        UserName = 'Label33'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 131498
        mmTop = 50536
        mmWidth = 1852
        BandType = 4
      end
      object lblCopia01: TppLabel
        UserName = 'lblCopia01'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6085
        mmLeft = 7673
        mmTop = 92604
        mmWidth = 26723
        BandType = 4
      end
      object lblCopia02: TppLabel
        UserName = 'Label13'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6085
        mmLeft = 117475
        mmTop = 92604
        mmWidth = 26723
        BandType = 4
      end
      object lblNota1: TppLabel
        UserName = 'lblNota1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 4233
        mmLeft = 1058
        mmTop = 18256
        mmWidth = 98690
        BandType = 4
      end
      object lblNota2: TppLabel
        UserName = 'Label16'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 4233
        mmLeft = 111654
        mmTop = 18256
        mmWidth = 94456
        BandType = 4
      end
      object ppShape3: TppShape
        UserName = 'Shape3'
        mmHeight = 31750
        mmLeft = 67204
        mmTop = 22490
        mmWidth = 23548
        BandType = 4
      end
      object ppShape4: TppShape
        UserName = 'Shape4'
        mmHeight = 31750
        mmLeft = 176742
        mmTop = 22490
        mmWidth = 23548
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 9790
      mmPrintPosition = 0
      object pplFecha: TppLabel
        UserName = 'lFecha'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 0
        mmWidth = 96309
        BandType = 8
      end
      object pplFecha2: TppLabel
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
        mmLeft = 115094
        mmTop = 265
        mmWidth = 96309
        BandType = 8
      end
    end
  end
  object ppRepEfe_Laser: TppReport
    AutoStop = False
    DataPipeline = ppdComEfe
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 10000
    PrinterSetup.mmMarginLeft = 20000
    PrinterSetup.mmMarginRight = 20000
    PrinterSetup.mmMarginTop = 10000
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_201104_CAJ' +
      '\SRC_201104_CAJ\RecEfe.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 120
    Top = 200
    Version = '7.02'
    mmColumnWidth = 203200
    DataPipelineName = 'ppdComEfe'
    object ppHeaderBand2: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 13494
      mmPrintPosition = 0
      object ppLabel11: TppLabel
        UserName = 'Label1'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 2910
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel12: TppLabel
        UserName = 'Label3'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 2910
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel16: TppLabel
        UserName = 'Label2'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 148696
        mmTop = 794
        mmWidth = 38365
        BandType = 0
      end
      object ppLabel17: TppLabel
        UserName = 'Label4'
        Caption = 'Sistema de Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 148696
        mmTop = 4763
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel29: TppLabel
        UserName = 'Label19'
        Caption = '(Copia)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 15cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 226219
        mmTop = 8996
        mmWidth = 11906
        BandType = 0
      end
      object ppLbl01_L: TppLabel
        UserName = 'Lbl01'
        AutoSize = False
        Caption = '15:20'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 3175
        mmTop = 8996
        mmWidth = 56621
        BandType = 0
      end
      object ppLbl02_L: TppLabel
        UserName = 'Lbl02'
        AutoSize = False
        Caption = '15:20'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 4233
        mmLeft = 148696
        mmTop = 9260
        mmWidth = 57415
        BandType = 0
      end
      object ppDBMonto01_L: TppLabel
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
        mmLeft = 58738
        mmTop = 1323
        mmWidth = 33338
        BandType = 0
      end
      object ppDBMonto02_L: TppLabel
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
        mmLeft = 204523
        mmTop = 1323
        mmWidth = 33338
        BandType = 0
      end
    end
    object ppDetailBand2: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 115094
      mmPrintPosition = 0
      object ppLDESC1A_L: TppLabel
        UserName = 'LDESC1A'
        AutoSize = False
        Caption = 'por el pr'#233'stamo N'#170' '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 2381
        mmTop = 13758
        mmWidth = 24077
        BandType = 4
      end
      object ppLabel38: TppLabel
        UserName = 'LDESC2A'
        AutoSize = False
        Caption = 'aprobado con fecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 55563
        mmTop = 13758
        mmWidth = 26670
        BandType = 4
      end
      object ppLabel39: TppLabel
        UserName = 'Label12'
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '--'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 7938
        mmTop = 46831
        mmWidth = 69321
        BandType = 4
      end
      object ppLabel40: TppLabel
        UserName = 'Label15'
        AutoSize = False
        Caption = 'D.N.I./L.E.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 61119
        mmWidth = 20373
        BandType = 4
      end
      object ppLabel41: TppLabel
        UserName = 'Label18'
        AutoSize = False
        Caption = 'V.B. CAJA  ...........................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 43127
        mmTop = 96838
        mmWidth = 50536
        BandType = 4
      end
      object pplDocumento_L: TppLabel
        UserName = 'lDocumento'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 13494
        mmTop = 265
        mmWidth = 75406
        BandType = 4
      end
      object pplMontosol_L: TppLabel
        UserName = 'lDocumento1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 2381
        mmTop = 5027
        mmWidth = 100806
        BandType = 4
      end
      object pplCrefotorg_L: TppLabel
        UserName = 'lCrefotorg'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 83079
        mmTop = 13758
        mmWidth = 20108
        BandType = 4
      end
      object pplCredid_L: TppLabel
        UserName = 'lCredid'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 27517
        mmTop = 13758
        mmWidth = 27252
        BandType = 4
      end
      object pplAsoapenom_L: TppLabel
        UserName = 'Label6'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1588
        mmTop = 53446
        mmWidth = 103188
        BandType = 4
      end
      object pplAsodni_L: TppLabel
        UserName = 'lAsodni'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 24077
        mmTop = 61119
        mmWidth = 28840
        BandType = 4
      end
      object pplUsuario_L: TppLabel
        UserName = 'lUsuario'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 57415
        mmTop = 101865
        mmWidth = 36248
        BandType = 4
      end
      object pplNumLet_L: TppLabel
        UserName = 'lNumLet'
        AutoSize = False
        Caption = 'lNumLet'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Roman 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 2381
        mmTop = 9525
        mmWidth = 100806
        BandType = 4
      end
      object ppLDESC1B_L: TppLabel
        UserName = 'LDESC1B'
        AutoSize = False
        Caption = 'por el pr'#233'stamo N'#170' '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 148167
        mmTop = 13758
        mmWidth = 24077
        BandType = 4
      end
      object ppLabel51: TppLabel
        UserName = 'Label101'
        AutoSize = False
        Caption = 'aprobado con fecha'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 200819
        mmTop = 13758
        mmWidth = 26723
        BandType = 4
      end
      object ppLabel52: TppLabel
        UserName = 'Label7'
        AutoSize = False
        Caption = 
          '----------------------------------------------------------------' +
          '-----'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 153988
        mmTop = 46831
        mmWidth = 69321
        BandType = 4
      end
      object ppLabel53: TppLabel
        UserName = 'Label8'
        AutoSize = False
        Caption = 'D.N.I./L.E.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 147638
        mmTop = 61119
        mmWidth = 20373
        BandType = 4
      end
      object ppLabel54: TppLabel
        UserName = 'Label14'
        AutoSize = False
        Caption = 'V.B. CAJA  ...........................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 186002
        mmTop = 96838
        mmWidth = 50536
        BandType = 4
      end
      object pplDocumento2_L: TppLabel
        UserName = 'lDocumento2'
        AutoSize = False
        Caption = 'lDocumento2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 159015
        mmTop = 0
        mmWidth = 75406
        BandType = 4
      end
      object pplMontosol2_L: TppLabel
        UserName = 'lMontosol2'
        AutoSize = False
        Caption = 'lMontosol2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 148167
        mmTop = 5027
        mmWidth = 100806
        BandType = 4
      end
      object pplCrefotorg2_L: TppLabel
        UserName = 'lCrefotorg1'
        AutoSize = False
        Caption = 'lCrefotorg1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 228865
        mmTop = 13758
        mmWidth = 20108
        BandType = 4
      end
      object pplCredid2_L: TppLabel
        UserName = 'lCredid1'
        AutoSize = False
        Caption = 'lCredid1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 173038
        mmTop = 13758
        mmWidth = 27252
        BandType = 4
      end
      object pplAsoapenom2_L: TppLabel
        UserName = 'lAsoapenom2'
        AutoSize = False
        Caption = 'lAsoapenom2'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 147373
        mmTop = 53446
        mmWidth = 103717
        BandType = 4
      end
      object pplAsodni2_L: TppLabel
        UserName = 'lAsodni1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 169863
        mmTop = 61119
        mmWidth = 28840
        BandType = 4
      end
      object pplUsuario2_L: TppLabel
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
        mmLeft = 200290
        mmTop = 101865
        mmWidth = 36248
        BandType = 4
      end
      object pplNumLet2_L: TppLabel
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
        mmLeft = 148167
        mmTop = 9525
        mmWidth = 100806
        BandType = 4
      end
      object ppLabel63: TppLabel
        UserName = 'Label5'
        AutoSize = False
        Caption = 'Direcci'#243'n'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 69321
        mmWidth = 20373
        BandType = 4
      end
      object ppLabel64: TppLabel
        UserName = 'Label9'
        AutoSize = False
        Caption = 'Direcci'#243'n'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 147638
        mmTop = 69321
        mmWidth = 20373
        BandType = 4
      end
      object ppLabel65: TppLabel
        UserName = 'Label10'
        AutoSize = False
        Caption = 'Telefono'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 1852
        mmTop = 84667
        mmWidth = 20108
        BandType = 4
      end
      object ppLabel66: TppLabel
        UserName = 'Label102'
        AutoSize = False
        Caption = 'Telefono'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 147638
        mmTop = 84402
        mmWidth = 20373
        BandType = 4
      end
      object ppLabel67: TppLabel
        UserName = 'lAsodni2'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 24077
        mmTop = 85725
        mmWidth = 43392
        BandType = 4
      end
      object ppLabel68: TppLabel
        UserName = 'Label21'
        AutoSize = False
        Caption = '.....................................................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 169863
        mmTop = 85461
        mmWidth = 43392
        BandType = 4
      end
      object ppLabel69: TppLabel
        UserName = 'Label22'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..........................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 24077
        mmTop = 70115
        mmWidth = 78317
        BandType = 4
      end
      object ppLabel70: TppLabel
        UserName = 'Label23'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..........................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 24077
        mmTop = 77788
        mmWidth = 78317
        BandType = 4
      end
      object ppLabel71: TppLabel
        UserName = 'Label24'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..........................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 169863
        mmTop = 70115
        mmWidth = 78317
        BandType = 4
      end
      object ppLabel72: TppLabel
        UserName = 'Label25'
        AutoSize = False
        Caption = 
          '................................................................' +
          '..........................'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 169863
        mmTop = 77788
        mmWidth = 78317
        BandType = 4
      end
      object ppLabel73: TppLabel
        UserName = 'Label103'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 22225
        mmTop = 84667
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel74: TppLabel
        UserName = 'Label27'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 22490
        mmTop = 69321
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel75: TppLabel
        UserName = 'Label28'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 22490
        mmTop = 61119
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel76: TppLabel
        UserName = 'Label31'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 167746
        mmTop = 84667
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel77: TppLabel
        UserName = 'Label32'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 168011
        mmTop = 69321
        mmWidth = 1852
        BandType = 4
      end
      object ppLabel78: TppLabel
        UserName = 'Label33'
        AutoSize = False
        Caption = ':'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 168011
        mmTop = 61119
        mmWidth = 1852
        BandType = 4
      end
      object lblCopia01_L: TppLabel
        UserName = 'lblCopia01'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 16
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6615
        mmLeft = 38100
        mmTop = 108479
        mmWidth = 30163
        BandType = 4
      end
      object lblCopia02_L: TppLabel
        UserName = 'Label13'
        Caption = '( C O P I A )'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 16
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 6615
        mmLeft = 184150
        mmTop = 108479
        mmWidth = 30163
        BandType = 4
      end
      object lblNota1_L: TppLabel
        UserName = 'lblNota1'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 4233
        mmLeft = 2381
        mmTop = 18256
        mmWidth = 100806
        BandType = 4
      end
      object lblNota2_L: TppLabel
        UserName = 'Label16'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        Visible = False
        mmHeight = 4233
        mmLeft = 148167
        mmTop = 18256
        mmWidth = 100806
        BandType = 4
      end
      object ppShape1: TppShape
        UserName = 'Shape1'
        mmHeight = 29369
        mmLeft = 79640
        mmTop = 22754
        mmWidth = 23548
        BandType = 4
      end
      object ppShape2: TppShape
        UserName = 'Shape2'
        mmHeight = 29369
        mmLeft = 225425
        mmTop = 22754
        mmWidth = 23548
        BandType = 4
      end
    end
    object ppFooterBand2: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand1: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 11642
      mmPrintPosition = 0
      object pplFecha_L: TppLabel
        UserName = 'lFecha'
        AutoSize = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 9260
        mmTop = 529
        mmWidth = 96309
        BandType = 7
      end
      object pplFecha2_L: TppLabel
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
        mmLeft = 154782
        mmTop = 794
        mmWidth = 96309
        BandType = 7
      end
    end
  end
end
