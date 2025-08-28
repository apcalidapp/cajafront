object fConcDes: TfConcDes
  Left = 638
  Top = 298
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Conciliaci'#243'n de Caja'
  ClientHeight = 574
  ClientWidth = 789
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
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object grbConciliacion: TGroupBox
    Left = 0
    Top = -6
    Width = 780
    Height = 574
    TabOrder = 0
    object TLabel
      Left = 9
      Top = 9
      Width = 120
      Height = 13
      Caption = 'Fecha de Operaci'#243'n:'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblUsr: TLabel
      Left = 58
      Top = 62
      Width = 47
      Height = 16
      Caption = 'Cajero'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object lblTit: TLabel
      Left = 140
      Top = 9
      Width = 139
      Height = 13
      Caption = 'Orig'#233'n de Operaciones: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Z1bbtnRep01: TSpeedButton
      Tag = 300
      Left = 282
      Top = 57
      Width = 94
      Height = 25
      Cursor = crHandPoint
      Caption = 'Procesar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
        333333333337FF3333333333330003333333333333777F333333333333080333
        3333333F33777FF33F3333B33B000B33B3333373F777773F7333333BBB0B0BBB
        33333337737F7F77F333333BBB0F0BBB33333337337373F73F3333BBB0F7F0BB
        B333337F3737F73F7F3333BB0FB7BF0BB3333F737F37F37F73FFBBBB0BF7FB0B
        BBB3773F7F37337F377333BB0FBFBF0BB333337F73F333737F3333BBB0FBF0BB
        B3333373F73FF7337333333BBB000BBB33333337FF777337F333333BBBBBBBBB
        3333333773FF3F773F3333B33BBBBB33B33333733773773373333333333B3333
        333333333337F33333333333333B333333333333333733333333}
      Margin = 5
      NumGlyphs = 2
      ParentFont = False
      OnClick = Z1bbtnRep01Click
    end
    object pnlAsig: TPanel
      Left = 16
      Top = 81
      Width = 413
      Height = 182
      BorderStyle = bsSingle
      Color = 10207162
      TabOrder = 0
      object TLabel
        Left = 16
        Top = 1
        Width = 34
        Height = 16
        Alignment = taCenter
        Caption = 'Monto'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object TLabel
        Left = 10
        Top = 14
        Width = 46
        Height = 16
        Alignment = taCenter
        Caption = 'Asignado'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbeMtoOto: TwwDBEdit
        Left = 61
        Top = 7
        Width = 100
        Height = 22
        BorderStyle = bsNone
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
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
      object z2bbtnCancelar: TfcShapeBtn
        Left = 381
        Top = 3
        Width = 26
        Height = 26
        Hint = 'Cancelar'
        Color = 10207162
        DitherColor = clWhite
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          04000000000068010000CE0E0000D80E00001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033911833333333333333333F333333333333
          0000339111833333911333333388F333333F3333000033911118333911118333
          38F38F333F88F33300003339111183911111833338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003339
          1118333911183333338F33838F338F33000033911183333391118333338FF833
          38F338F300003391183333333911133333388333338FFF830000333913333333
          3391833333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        Options = [boFocusable]
        ParentClipping = True
        ParentShowHint = False
        RoundRectBias = 25
        ShadeStyle = fbsHighlight
        Shape = bsEllipse
        ShowHint = True
        TabOrder = 3
        TabStop = True
        TextOptions.Alignment = taCenter
        TextOptions.VAlignment = vaVCenter
        OnClick = z2bbtnCancelarClick
      end
      object BitGrabar: TfcShapeBtn
        Left = 353
        Top = 3
        Width = 26
        Height = 26
        Hint = 'Adicionar'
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
        TabOrder = 2
        TabStop = True
        TextOptions.Alignment = taCenter
        TextOptions.VAlignment = vaVCenter
        OnClick = BitGrabarClick
      end
      object dtgDetAsig: TwwDBGrid
        Left = 1
        Top = 29
        Width = 406
        Height = 147
        DisableThemesInTitle = False
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        DataSource = DM1.dsCEdu
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
        ParentFont = False
        TabOrder = 4
        TitleAlignment = taCenter
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -9
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        TitleLines = 2
        TitleButtons = False
        OnDrawDataCell = dtgDetAsigDrawDataCell
      end
      object DBLCTipoAsignacion: TwwDBLookupCombo
        Left = 164
        Top = 5
        Width = 66
        Height = 23
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Courier New'
        Font.Style = []
        CharCase = ecUpperCase
        DropDownAlignment = taLeftJustify
        Options = [loColLines, loRowLines]
        Style = csDropDownList
        ParentFont = False
        TabOrder = 1
        AutoDropDown = True
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = DBLCTipoAsignacionChange
      end
      object edTipoAsignacion: TEdit
        Left = 230
        Top = 5
        Width = 121
        Height = 23
        Enabled = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
    end
    object Panel5: TPanel
      Left = 7
      Top = 22
      Width = 126
      Height = 33
      BorderStyle = bsSingle
      Color = 13165023
      TabOrder = 1
      object dpkFecOpe: TwwDBDateTimePicker
        Left = 4
        Top = 3
        Width = 115
        Height = 23
        BorderStyle = bsNone
        CalendarAttributes.Alignment = wwdtaCenter
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -8
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        Frame.Enabled = True
        Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = []
        ParentFont = False
        ShowButton = True
        TabOrder = 0
        OnChange = dpkFecOpeChange
        OnExit = dpkFecOpeExit
      end
    end
    object Panel1: TPanel
      Left = 433
      Top = 11
      Width = 341
      Height = 252
      BevelOuter = bvLowered
      Caption = 'Panel1'
      Color = 10207162
      TabOrder = 2
      object TLabel
        Left = 7
        Top = 1
        Width = 157
        Height = 19
        Caption = 'Denominaci'#243'n De Billetes'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dtgValor: TwwDBGrid
        Left = 4
        Top = 17
        Width = 333
        Height = 232
        DisableThemesInTitle = False
        Selected.Strings = (
          'cdsValor'#9'9'#9'Denominaci'#243'n'
          'cdsCantidad'#9'12'#9'Cantidad'
          'cdsMonto'#9'14'#9'Total')
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        DataSource = dsValor
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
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
        OnDblClick = dtgValorDblClick
      end
      object pIngMonto: TPanel
        Left = 48
        Top = 77
        Width = 231
        Height = 73
        Caption = 'pIngMonto'
        Color = 10207162
        TabOrder = 0
        Visible = False
        object Shape1: TShape
          Left = 5
          Top = 3
          Width = 223
          Height = 65
          Brush.Color = 10207162
        end
        object TLabel
          Left = 18
          Top = 9
          Width = 38
          Height = 15
          Caption = 'Monto :'
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
        end
        object dbeValor: TwwDBEdit
          Left = 16
          Top = 28
          Width = 142
          Height = 27
          BorderStyle = bsNone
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
          OnExit = dbeValorExit
          OnKeyPress = dbeValorKeyPress
        end
        object bitValor: TfcShapeBtn
          Left = 167
          Top = 26
          Width = 30
          Height = 31
          Hint = 'Ingresar Monto'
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
          TabOrder = 1
          TabStop = True
          TextOptions.Alignment = taCenter
          TextOptions.VAlignment = vaVCenter
          OnClick = bitValorClick
        end
        object bbtnSaleMonedeo: TBitBtn
          Left = 203
          Top = 6
          Width = 22
          Height = 22
          TabOrder = 2
          OnClick = bbtnSaleMonedeoClick
          Glyph.Data = {
            DE010000424DDE01000000000000760000002800000024000000120000000100
            0400000000006801000000000000000000001000000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            333333333333333333333333000033338833333333333333333F333333333333
            0000333911833333983333333388F333333F3333000033391118333911833333
            38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
            911118111118333338F3338F833338F3000033333911111111833333338F3338
            3333F8330000333333911111183333333338F333333F83330000333333311111
            8333333333338F3333383333000033333339111183333333333338F333833333
            00003333339111118333333333333833338F3333000033333911181118333333
            33338333338F333300003333911183911183333333383338F338F33300003333
            9118333911183333338F33838F338F33000033333913333391113333338FF833
            38F338F300003333333333333919333333388333338FFF830000333333333333
            3333333333333333333888330000333333333333333333333333333333333333
            0000}
          NumGlyphs = 2
        end
      end
    end
    object Panel2: TPanel
      Left = 16
      Top = 266
      Width = 761
      Height = 271
      Caption = 'Panel2'
      TabOrder = 3
      object Shape3: TShape
        Left = 375
        Top = 17
        Width = 381
        Height = 250
        Brush.Color = 10207162
      end
      object Shape2: TShape
        Left = 4
        Top = 17
        Width = 371
        Height = 250
        Brush.Color = 10207162
        Enabled = False
      end
      object TLabel
        Left = 10
        Top = 1
        Width = 174
        Height = 16
        Caption = 'Liquidaci'#243'n De Cierre De Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object TLabel
        Left = 10
        Top = 18
        Width = 50
        Height = 16
        Caption = 'Ingresos'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clTeal
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object TLabel
        Left = 384
        Top = 18
        Width = 45
        Height = 16
        Caption = 'Egresos'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clTeal
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object TLabel
        Left = 479
        Top = 243
        Width = 126
        Height = 16
        Caption = 'Devolucion a Boveda :'
        Color = 10207162
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Comic Sans MS'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object dtgIng: TwwDBGrid
        Left = 6
        Top = 34
        Width = 366
        Height = 200
        DisableThemesInTitle = False
        Selected.Strings = (
          'Id'#9'3'#9'Id'
          'IdDes'#9'40'#9'Concepto'
          'Importe'#9'10'#9'Importe')
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        DataSource = dsIngresos
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
        ParentFont = False
        TabOrder = 0
        TitleAlignment = taCenter
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        TitleLines = 1
        TitleButtons = False
      end
      object dtgEgr: TwwDBGrid
        Left = 377
        Top = 34
        Width = 376
        Height = 201
        DisableThemesInTitle = False
        PictureMasks.Strings = (
          
            'Id'#9'{{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]],(' +
            '{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]),[-]{' +
            '{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]}'#9'T'#9'T')
        Selected.Strings = (
          'Id'#9'3'#9'Id'#9#9
          'IdDes'#9'40'#9'Concepto'#9#9
          'Importe'#9'10'#9'Importe'#9#9
          'Comision'#9'10'#9'Comisi'#243'n'#9#9
          'Redondeo'#9'10'#9'Redondeo'#9#9)
        IniAttributes.Delimiter = ';;'
        TitleColor = clBtnFace
        FixedCols = 0
        ShowHorzScrollBar = True
        DataSource = dsEgresos
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
        ParentFont = False
        TabOrder = 1
        TitleAlignment = taCenter
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        TitleLines = 1
        TitleButtons = False
        OnDblClick = dtgEgrDblClick
      end
    end
    object BitPrint: TBitBtn
      Left = 472
      Top = 542
      Width = 88
      Height = 26
      Hint = 'Imprimir'
      Caption = 'Imprimir'
      TabOrder = 5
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
    object BitSalir: TBitBtn
      Left = 688
      Top = 542
      Width = 88
      Height = 26
      Caption = '&Salir'
      TabOrder = 6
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
    object bitGraCie: TfcShapeBtn
      Left = 380
      Top = 542
      Width = 88
      Height = 26
      Hint = 'Grabar'
      Caption = 'Grabar'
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
      TabOrder = 4
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = bitGraCieClick
    end
    object DBLkOfiDes: TwwDBLookupCombo
      Left = 140
      Top = 24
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
      ParentFont = False
      TabOrder = 7
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLkOfiDesChange
    end
    object pnlOfiDes: TPanel
      Left = 190
      Top = 23
      Width = 197
      Height = 30
      Caption = 'Panel1'
      Enabled = False
      TabOrder = 8
      Visible = False
      object EdtOfiDes: TEdit
        Left = 3
        Top = 3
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
    object DBLUsuarios: TwwDBLookupCombo
      Left = 108
      Top = 57
      Width = 155
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Courier New'
      Font.Style = []
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'USERID'#9'15'#9'Usuarios'#9'F')
      LookupTable = DM1.cdsCtasBco
      LookupField = 'USERID'
      Options = [loColLines, loRowLines]
      Enabled = False
      ParentFont = False
      TabOrder = 9
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
    end
    object Bitcerrarcajas: TfcShapeBtn
      Left = 563
      Top = 542
      Width = 123
      Height = 26
      Hint = 'Cierre Extraordinario'
      Caption = 'Cierre Extraordinario'
      Color = clBtnFace
      DitherColor = clWhite
      Enabled = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000484848474747
        4747474747474747474747474747474747474747474747474B4B4B0B0B0BDEDE
        DEFFFFFFFFFFFFFFFFFF4848484343433A3A3A3232323434344343433E3E3E3E
        3E3E3E3E3E3E3E3E4343430F0F0F191919FFFFFFFFFFFFFFFFFF4444446B6B6B
        A9A9A9FCFCFCEFEFEF5858588383837F7F7F7F7F7F7F7F7F7F7F7F8383837F7F
        7F6767676F6F6F1F1F1F4848482F2F2FFAFAFAE7E7E7D2D2D24E4E4EFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5A5A5A484848333333
        F5F5F5DDDDDD393939FFFFFFFFFFFFE9BCBCFF7171FFD3D3FFFFFFEBFFFFFF61
        61FFFFFF3F3F3FFFFFFF4848482F2F2FF9F9F9D2D2D24C4C4CFFFFFFE90000FF
        0000FF5252FF0000FFFFFFEB0303FF1212FFFFFF5C5C5CFFFFFF444444616161
        F1F1F12F2F2FFFFFFFFFFFFFFF7171FFFFFFED0000EDCFCFEDCFCFFF0000FAFF
        FF444444FFFFFFFFFFFF444444666666969696AFAFAFFFFFFFFFBCBCFF9090FF
        0000EB7171FFFFFFED0606EE6E6EFFFFFF5C5C5CFFFFFFFFFFFF4444446C6C6C
        4A4A4AFFFFFFFF6F6FFFDCDCE98787FF0000FFFBFBE9D3D3FF0000FAFFFF4444
        44FFFFFFFFFFFFFFFFFF444444747474767676E1FEFEFF0000FF9E9EFF0000FF
        FFFFFF0000FF0000E9CBCBFFFFFF626262FFFFFFFFFFFFFFFFFF545450000000
        FFFFFFFFFFFFFF7777FF6969E9FFFFFFFFFFFFD3D3FF6F6FFFFFFFA7A7A7BEBE
        BEFFFFFFFFFFFFFFFFFF2424422A2A0BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF4A4A4AFFFFFFFFFFFFFFFFFFFFFFFF0000860000D4
        0000FF0000FF0000FF0000FF0000FF0000E19100000000FF0000FF828262FFFF
        FFFFFFFFFFFFFFFFFFFF00007F0000D2500080A100006B003F9D00006B003F95
        00009900000000FF0000BCD3D3BCFFFFFFFFFFFFFFFFFFFFFFFF00007B0000D2
        500080A100006B003F9D00006B003F9D00006F00375C0070000068FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF5858A50000C00000FF0000FF0000FF0000FF0000FF00
        00FF0000FF0000FF3F3FBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      NumGlyphs = 0
      Options = [boFocusable]
      ParentClipping = True
      ParentShowHint = False
      RoundRectBias = 25
      ShadeColors.BtnFocus = clNavy
      ShadeStyle = fbsHighlight
      ShowHint = True
      TabOrder = 10
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = BitcerrarcajasClick
    end
    object dbeDevBov: TwwDBEdit
      Left = 625
      Top = 505
      Width = 142
      Height = 23
      BorderStyle = bsNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Comic Sans MS'
      Font.Style = []
      Frame.Enabled = True
      Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
      UnboundDataType = wwDefault
      UnboundAlignment = taRightJustify
      WantReturns = False
      WordWrap = False
      OnExit = dbeValorExit
      OnKeyPress = dbeValorKeyPress
    end
    object bbtnSobranteFis: TBitBtn
      Left = 16
      Top = 542
      Width = 106
      Height = 26
      Caption = 'Sobrante F'#237'sico (Ing)'
      Enabled = False
      TabOrder = 12
      OnClick = bbtnSobranteFisClick
      Layout = blGlyphRight
    end
    object bbtnFaltanteFis: TBitBtn
      Left = 124
      Top = 542
      Width = 105
      Height = 26
      Caption = 'Faltante F'#237'sico (Egr)'
      Enabled = False
      TabOrder = 13
      OnClick = bbtnFaltanteFisClick
      Layout = blGlyphRight
    end
  end
  object btnapecajext: TBitBtn
    Left = 232
    Top = 537
    Width = 144
    Height = 26
    Caption = 'Aperturar caja extraordinario'
    TabOrder = 1
    OnClick = btnapecajextClick
  end
  object cdsValor: TwwClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'cdsValor'
        DataType = ftFloat
      end
      item
        Name = 'cdsCantidad'
        DataType = ftFloat
      end
      item
        Name = 'cdsMonto'
        DataType = ftCurrency
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    PictureMasks.Strings = (
      
        'TRES'#9'{{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]' +
        ',({{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]),[-' +
        ']{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]}'#9'T'#9'F')
    ValidateWithMask = True
    Left = 664
    Top = 184
    Data = {
      640000009619E0BD010000001800000003000000000003000000640008636473
      56616C6F7208000400000000000B63647343616E746964616408000400000000
      00086364734D6F6E746F08000400000001000753554254595045020049000600
      4D6F6E6579000000}
  end
  object dsValor: TDataSource
    DataSet = cdsValor
    Left = 696
    Top = 176
  end
  object ppRepLiq: TppReport
    AutoStop = False
    DataPipeline = dbp1
    PassSetting = psTwoPass
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Carta'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279000
    PrinterSetup.mmPaperWidth = 216000
    PrinterSetup.PaperSize = 1
    Template.FileName = 'C:\Users\hnoriega.DERRAMA\Desktop\Balancin.rtm'
    Units = utMillimeters
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 216
    Top = 395
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'dbp1'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 34925
      mmPrintPosition = 0
      object ppShape1: TppShape
        UserName = 'Shape1'
        Visible = False
        mmHeight = 5556
        mmLeft = 42598
        mmTop = 3175
        mmWidth = 91017
        BandType = 0
      end
      object pMemo01: TppMemo
        UserName = 'pMemo01'
        Caption = 
          'CUOTAS PAGADAS                            57,768.92'#13#10'APORTES PAG' +
          'ADOS                              960.75'#13#10'COBRANZA X SERVICIOS  ' +
          '                     5,322.99'#13#10'PAGOS X DEVOLUCION AL FSC        ' +
          '            150.00'#13#10'SOBRANTE FISICO                            1' +
          ',000.04'#13#10#13#10'Total Ingresos            S/.            322,651.70'#13#10 +
          #13#10#13#10'EGRESOS  :'#13#10'---------'#13#10#13#10'DEP'#211'SITOS CUENTA AHORROS BN - GESFO' +
          'N       2,478.50'#13#10'DEP'#211'SITOS CUENTA AHORROS DEVOLUCIONES         ' +
          ' 0.00'#13#10'DEP'#211'SITOS CUENTA AHORROS DEV.EXC.FSC           0.00'#13#10'DEP'#211 +
          'SITOS CUENTA AHORROS BENEFICIO             0.00'#13#10'DEP'#211'SITOS CUENT' +
          'A AHORROS CR'#201'DITOS              0.00'#13#10'DESEMBOLSO DE CR'#201'DITOS    ' +
          '                71,691.95'#13#10'DEVOLUCIONES(CUOTAS)                 ' +
          '          0.00'#13#10'DEVOLUCIONES(APORTES)                          0' +
          '.00'#13#10'DEVOLUCIONES(EXCESOS FSC)                      0.00'#13#10'MOVILI' +
          'DAD                                      0.00'#13#10'ENTREGAS POR REND' +
          'IR                            0.00'#13#10'DEVUELTO DEP'#211'SITOS BANCO    ' +
          '                   0.00'#13#10'DEVUELTO REMESAS                       ' +
          '   71,402.00'#13#10'DEVOLUCI'#211'N B'#211'VEDA                            250.0' +
          '0'#13#10'FALTANTE F'#205'SICO                                0.00'#13#10#13#10'Total ' +
          'Egresos             S/.            322,651.70'#13#10#13#10#13#10'-------------' +
          '--------------------------------------'#13#10'SALDO                   ' +
          '  S/.                   .00'#13#10'-----------------------------------' +
          '----------------'#13#10
        CharWrap = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = []
        Lines.Strings = (
          'INGRESOS : '
          '---------'
          '15/03/2018 09:00:34 - BOV                       .00'
          '15/03/2018 09:17:10 - REM                100,000.00'
          '15/03/2018 10:02:12 - REM                107,041.00'
          '15/03/2018 11:07:58 - BOV                    450.00'
          '15/03/2018 11:08:07 - BOV                  1,000.00'
          '15/03/2018 11:08:16 - BOV                  1,000.00'
          '15/03/2018 11:08:23 - BOV                  1,200.00'
          '15/03/2018 11:08:30 - BOV                  1,900.00'
          '15/03/2018 11:08:40 - BOV                  1,000.00'
          '15/03/2018 11:08:56 - BOV                    700.00'
          '15/03/2018 11:09:05 - BOV                    500.00'
          '15/03/2018 11:09:12 - BOV                  1,200.00'
          '15/03/2018 11:09:22 - BOV                  1,500.00'
          '15/03/2018 11:09:29 - BOV                  1,500.00'
          '15/03/2018 11:09:37 - BOV                  1,980.00'
          '15/03/2018 11:09:45 - BOV                    990.00'
          '15/03/2018 11:09:51 - BOV                    840.00'
          '15/03/2018 11:09:57 - BOV                  1,500.00'
          '15/03/2018 11:10:03 - BOV                  2,500.00'
          '15/03/2018 11:10:12 - BOV                  2,500.00'
          '15/03/2018 11:10:17 - BOV                  2,500.00'
          '15/03/2018 11:10:24 - BOV                  6,500.00'
          '15/03/2018 11:10:31 - BOV                  2,500.00'
          '15/03/2018 11:10:37 - BOV                  2,100.00'
          '15/03/2018 11:10:46 - BOV                  2,500.00'
          '15/03/2018 11:10:54 - BOV                  2,500.00'
          '15/03/2018 11:11:02 - BOV                  1,500.00'
          '15/03/2018 11:11:09 - BOV                    248.00'
          '15/03/2018 11:11:17 - BOV                  2,500.00'
          '15/03/2018 11:11:23 - BOV                  1,200.00'
          '15/03/2018 11:11:31 - BOV                    600.00'
          '15/03/2018 11:11:38 - BOV                  1,000.00'
          '15/03/2018 11:11:48 - BOV                  2,500.00'
          'CUOTAS PAGADAS                            57,768.92'
          'APORTES PAGADOS                              960.75'
          'COBRANZA X SERVICIOS                       5,322.99'
          'PAGOS X DEVOLUCION AL FSC                    150.00'
          'SOBRANTE FISICO                            1,000.04'
          ''
          'Total Ingresos            S/.            322,651.70'
          ''
          ''
          'EGRESOS  :'
          '---------'
          'DEP'#211'SITOS CUENTA AHORROS BN - GESFON       2,478.50'
          'DEP'#211'SITOS CUENTA AHORROS DEVOLUCIONES          0.00'
          'DEP'#211'SITOS CUENTA AHORROS DEV.EXC.FSC           0.00'
          'DEP'#211'SITOS CUENTA AHORROS BENEFICIO             0.00'
          'DEP'#211'SITOS CUENTA AHORROS CR'#201'DITOS              0.00'
          'DESEMBOLSO DE CR'#201'DITOS                    71,691.95'
          'DEVOLUCIONES(CUOTAS)                           0.00'
          'DEVOLUCIONES(APORTES)                          0.00'
          'DEVOLUCIONES(EXCESOS FSC)                      0.00'
          'MOVILIDAD                                      0.00'
          'ENTREGAS POR RENDIR                            0.00'
          'DEVUELTO DEP'#211'SITOS BANCO                       0.00'
          'DEVUELTO REMESAS                          71,402.00'
          'DEVOLUCI'#211'N B'#211'VEDA                            250.00'
          'FALTANTE F'#205'SICO                                0.00'
          ''
          'Total Egresos             S/.            322,651.70'
          ''
          ''
          '---------------------------------------------------'
          'SALDO                     S/.                   .00'
          '---------------------------------------------------')
        Transparent = True
        Visible = False
        mmHeight = 5556
        mmLeft = 35190
        mmTop = 2646
        mmWidth = 101336
        BandType = 0
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object pMemo02: TppMemo
        UserName = 'pMemo02'
        Caption = 
          '    200.00 -          0                   0.00'#13#10'    100.00 -    ' +
          '      0                   0.00'#13#10'     50.00 -          0         ' +
          '          0.00'#13#10'     20.00 -          0                   0.00'#13#10 +
          '     10.00 -          0                   0.00'#13#10'      5.00 -    ' +
          '      0                   0.00'#13#10'      2.00 -          0         ' +
          '          0.00'#13#10'      1.00 -          0                   0.00'#13#10 +
          '      0.50 -          0                   0.00'#13#10'      0.20 -    ' +
          '      0                   0.00'#13#10'      0.10 -          0         ' +
          '          0.00'#13#10'                                --------------  ' +
          ' '#13#10'       Total               S/.            0.00'#13#10#13#10#13#10#13#10'_______' +
          '_________________________________________'#13#10#13#10'(**)COBRANZA X SERV' +
          'ICIOS DOLARES       US$0.00'#13#10' ** Importe para control, no se'#13#10'  ' +
          '  incluye en el calculo'#13#10
        CharWrap = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = []
        Lines.Strings = (
          '    200.00 -          0                   0.00'
          '    100.00 -          0                   0.00'
          '     50.00 -          0                   0.00'
          '     20.00 -          0                   0.00'
          '     10.00 -          0                   0.00'
          '      5.00 -          0                   0.00'
          '      2.00 -          0                   0.00'
          '      1.00 -          0                   0.00'
          '      0.50 -          0                   0.00'
          '      0.20 -          0                   0.00'
          '      0.10 -          0                   0.00'
          '                                --------------   '
          '       Total               S/.            0.00'
          ''
          ''
          ''
          '________________________________________________'
          ''
          '(**)COBRANZA X SERVICIOS DOLARES       US$0.00'
          ' ** Importe para control, no se'
          '    incluye en el calculo')
        Transparent = True
        Visible = False
        mmHeight = 3704
        mmLeft = 43921
        mmTop = 4233
        mmWidth = 92604
        BandType = 0
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeading = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        AutoSize = False
        Caption = 'LIQUIDACION DE CIERRE DE CAJA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 12
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4763
        mmLeft = 42863
        mmTop = 9525
        mmWidth = 100806
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 171980
        mmTop = 5821
        mmWidth = 19262
        BandType = 0
      end
      object ppLabel16: TppLabel
        UserName = 'Label16'
        Caption = 'Derrama Magisterial'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 0
        mmTop = 0
        mmWidth = 28152
        BandType = 0
      end
      object ppLabel17: TppLabel
        UserName = 'Label17'
        Caption = 'Sistema De Caja'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 0
        mmTop = 4763
        mmWidth = 24871
        BandType = 0
      end
      object ppLabel18: TppLabel
        UserName = 'Label18'
        Caption = 'Fecha  '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 155840
        mmTop = 1058
        mmWidth = 10372
        BandType = 0
      end
      object ppLabel19: TppLabel
        UserName = 'Label19'
        Caption = 'Hora    '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 155840
        mmTop = 5292
        mmWidth = 11853
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 171980
        mmTop = 1058
        mmWidth = 14817
        BandType = 0
      end
      object ppLabel50: TppLabel
        UserName = 'Label401'
        AutoSize = False
        Caption = ': '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 168275
        mmTop = 5556
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel51: TppLabel
        UserName = 'Label402'
        AutoSize = False
        Caption = ': '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 17cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 168275
        mmTop = 1058
        mmWidth = 1323
        BandType = 0
      end
      object ppCajero: TppLabel
        UserName = 'Cajero'
        AutoSize = False
        Caption = 'CAJERO(A)     : LIZ ROMERO ROQUE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3598
        mmLeft = 1058
        mmTop = 22754
        mmWidth = 94721
        BandType = 0
      end
      object ppFecha: TppLabel
        UserName = 'Cajero1'
        AutoSize = False
        Caption = 'FECHA CIERRE  : 15/03/2018'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3598
        mmLeft = 1058
        mmTop = 17992
        mmWidth = 94721
        BandType = 0
      end
      object ppOficina: TppLabel
        UserName = 'ppOficina'
        AutoSize = False
        Caption = 'OFICINA       : SEDE CENTRAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3598
        mmLeft = 1058
        mmTop = 26988
        mmWidth = 94721
        BandType = 0
      end
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        VarType = vtPageSetDesc
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 3440
        mmLeft = 155840
        mmTop = 10319
        mmWidth = 24871
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 6350
      mmPrintPosition = 0
      object ppSubReport1: TppSubReport
        UserName = 'SubReport1'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentPrinterSetup = False
        ParentWidth = False
        TraverseAllData = False
        DataPipelineName = 'ppdDet01'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 529
        mmWidth = 98425
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport1: TppChildReport
          AutoStop = False
          DataPipeline = ppdDet01
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279000
          PrinterSetup.mmPaperWidth = 216000
          PrinterSetup.PaperSize = 1
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppdDet01'
          object ppTitleBand1: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 1058
            mmPrintPosition = 0
          end
          object ppDetailBand2: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3704
            mmPrintPosition = 0
            object ppDBText2: TppDBText
              UserName = 'DBText2'
              DataField = 'DETALLE'
              DataPipeline = ppdDet01
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'ppdDet01'
              mmHeight = 3387
              mmLeft = 529
              mmTop = 0
              mmWidth = 124884
              BandType = 4
            end
          end
          object ppSummaryBand1: TppSummaryBand
            PrintHeight = phDynamic
            mmBottomOffset = 0
            mmHeight = 20108
            mmPrintPosition = 0
            object ppSubReport3: TppSubReport
              UserName = 'SubReport3'
              ExpandAll = False
              NewPrintJob = False
              OutlineSettings.CreateNode = True
              TraverseAllData = False
              DataPipelineName = 'ppdRem'
              mmHeight = 5027
              mmLeft = 0
              mmTop = 5556
              mmWidth = 203300
              BandType = 7
              mmBottomOffset = 0
              mmOverFlowOffset = 0
              mmStopPosition = 0
              object ppChildReport3: TppChildReport
                AutoStop = False
                DataPipeline = ppdRem
                PrinterSetup.BinName = 'Default'
                PrinterSetup.DocumentName = 'Report'
                PrinterSetup.PaperName = 'Carta'
                PrinterSetup.PrinterName = 'Default'
                PrinterSetup.mmMarginBottom = 6350
                PrinterSetup.mmMarginLeft = 6350
                PrinterSetup.mmMarginRight = 6350
                PrinterSetup.mmMarginTop = 6350
                PrinterSetup.mmPaperHeight = 279000
                PrinterSetup.mmPaperWidth = 216000
                PrinterSetup.PaperSize = 1
                Units = utMillimeters
                Version = '7.02'
                mmColumnWidth = 0
                DataPipelineName = 'ppdRem'
                object ppTitleBand3: TppTitleBand
                  mmBottomOffset = 0
                  mmHeight = 2117
                  mmPrintPosition = 0
                end
                object ppDetailBand4: TppDetailBand
                  mmBottomOffset = 0
                  mmHeight = 4763
                  mmPrintPosition = 0
                  object ppDBText1: TppDBText
                    UserName = 'DBText1'
                    DataField = 'PRECINTO'
                    DataPipeline = ppdRem
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Name = 'Courier New'
                    Font.Size = 9
                    Font.Style = []
                    Transparent = True
                    DataPipelineName = 'ppdRem'
                    mmHeight = 3440
                    mmLeft = 34925
                    mmTop = 794
                    mmWidth = 17198
                    BandType = 4
                  end
                  object ppLabel5: TppLabel
                    UserName = 'Label5'
                    Caption = 'PRECINTO No:'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Name = 'Courier New'
                    Font.Size = 9
                    Font.Style = []
                    Transparent = True
                    mmHeight = 3440
                    mmLeft = 9790
                    mmTop = 794
                    mmWidth = 22754
                    BandType = 4
                  end
                end
                object ppSummaryBand4: TppSummaryBand
                  mmBottomOffset = 0
                  mmHeight = 0
                  mmPrintPosition = 0
                end
              end
            end
          end
        end
      end
      object ppSubReport2: TppSubReport
        UserName = 'SubReport2'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        ParentWidth = False
        TraverseAllData = False
        DataPipelineName = 'ppdDet02'
        mmHeight = 5027
        mmLeft = 102394
        mmTop = 529
        mmWidth = 98425
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport2: TppChildReport
          AutoStop = False
          DataPipeline = ppdDet02
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279000
          PrinterSetup.mmPaperWidth = 216000
          PrinterSetup.PaperSize = 1
          Units = utMillimeters
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppdDet02'
          object ppTitleBand2: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 14817
            mmPrintPosition = 0
            object ppShape2: TppShape
              UserName = 'Shape2'
              mmHeight = 6085
              mmLeft = 529
              mmTop = 6350
              mmWidth = 91017
              BandType = 1
            end
            object ppLabel1: TppLabel
              UserName = 'Label1'
              Caption = 'DETALLE'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3440
              mmLeft = 7938
              mmTop = 7673
              mmWidth = 13229
              BandType = 1
            end
            object ppLabel2: TppLabel
              UserName = 'Label2'
              Caption = 'TOTAL'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              Transparent = True
              mmHeight = 3440
              mmLeft = 73025
              mmTop = 7673
              mmWidth = 9525
              BandType = 1
            end
            object ppLabel3: TppLabel
              UserName = 'Label3'
              AutoSize = False
              Caption = 'BALANCIN DE DEVOLUCION A BOVEDA'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 11
              Font.Style = [fsBold]
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 4498
              mmLeft = 529
              mmTop = 794
              mmWidth = 91017
              BandType = 1
            end
            object ppLine2: TppLine
              UserName = 'Line2'
              Position = lpRight
              Weight = 0.750000000000000000
              mmHeight = 3969
              mmLeft = 89959
              mmTop = 12171
              mmWidth = 1588
              BandType = 1
            end
            object ppLine3: TppLine
              UserName = 'Line3'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 3969
              mmLeft = 529
              mmTop = 12435
              mmWidth = 1588
              BandType = 1
            end
          end
          object ppDetailBand3: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3704
            mmPrintPosition = 0
            object ppDBText4: TppDBText
              UserName = 'DBText2'
              DataField = 'DETALLE'
              DataPipeline = ppdDet02
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              ParentDataPipeline = False
              Transparent = True
              DataPipelineName = 'ppdDet02'
              mmHeight = 3440
              mmLeft = 1058
              mmTop = 0
              mmWidth = 89165
              BandType = 4
            end
            object ppLine1: TppLine
              UserName = 'Line1'
              Position = lpRight
              Weight = 0.750000000000000000
              mmHeight = 3969
              mmLeft = 89959
              mmTop = 0
              mmWidth = 1588
              BandType = 4
            end
            object ppLine4: TppLine
              UserName = 'Line4'
              Position = lpLeft
              Weight = 0.750000000000000000
              mmHeight = 3969
              mmLeft = 529
              mmTop = 0
              mmWidth = 1588
              BandType = 4
            end
          end
          object ppSummaryBand3: TppSummaryBand
            mmBottomOffset = 0
            mmHeight = 89429
            mmPrintPosition = 0
            object ppLabel6: TppLabel
              UserName = 'Label6'
              AutoSize = False
              Caption = '---------------------------------'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3440
              mmLeft = 14817
              mmTop = 31485
              mmWidth = 62971
              BandType = 7
            end
            object ppFirma01: TppLabel
              UserName = 'Firma01'
              AutoSize = False
              Caption = 'CAJERO(A)     : LIZ ROMERO ROQUE'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3440
              mmLeft = 14817
              mmTop = 35454
              mmWidth = 62971
              BandType = 7
            end
            object ppLabel7: TppLabel
              UserName = 'Label7'
              AutoSize = False
              Caption = 'V'#176'B'#176' Funcionario De Turno'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3440
              mmLeft = 14817
              mmTop = 71173
              mmWidth = 62971
              BandType = 7
            end
            object ppLabel8: TppLabel
              UserName = 'Label8'
              AutoSize = False
              Caption = '---------------------------------'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 9
              Font.Style = []
              TextAlignment = taCentered
              Transparent = True
              mmHeight = 3440
              mmLeft = 14817
              mmTop = 67204
              mmWidth = 62971
              BandType = 7
            end
            object ppLine5: TppLine
              UserName = 'Line5'
              Weight = 0.750000000000000000
              mmHeight = 2117
              mmLeft = 794
              mmTop = 0
              mmWidth = 90752
              BandType = 7
            end
          end
        end
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand2: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppPageStyle1: TppPageStyle
      EndPage = 0
      SinglePage = 0
      StartPage = 0
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dbp1: TppDBPipeline
    DataSource = DM1.dsListaCred
    UserName = 'dbp1'
    Left = 264
    Top = 405
  end
  object dsEgresos: TDataSource
    DataSet = cdsEgresos
    Left = 469
    Top = 340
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
    Left = 485
    Top = 380
    Data = {
      5B0000009619E0BD0100000018000000030000000000030000005B0002496401
      0049000000010005574944544802000200020005496444657301004900000001
      00055749445448020002002D0007496D706F72746508000400000000000000}
  end
  object dsIngresos: TDataSource
    DataSet = cdsIngresos
    Left = 69
    Top = 332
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
    Left = 85
    Top = 372
    Data = {
      5B0000009619E0BD0100000018000000030000000000030000005B0002496401
      0049000000010005574944544802000200020005496444657301004900000001
      0005574944544802000200140007496D706F72746508000400000000000000}
  end
  object ppd1: TppDesigner
    Caption = 'ReportBuilder'
    DataSettings.SessionType = 'BDESession'
    DataSettings.AllowEditSQL = False
    DataSettings.CollationType = ctASCII
    DataSettings.DatabaseType = dtParadox
    DataSettings.IsCaseSensitive = True
    DataSettings.SQLType = sqBDELocal
    Position = poScreenCenter
    Report = ppRepLiq
    IniStorageType = 'IniFile'
    IniStorageName = '($WINSYS)\RBuilder.ini'
    WindowHeight = 400
    WindowLeft = 100
    WindowTop = 50
    WindowWidth = 600
    Left = 312
    Top = 389
  end
  object ppdDet01: TppDBPipeline
    DataSource = DM1.dsReporteDet01
    UserName = 'dDet01'
    Left = 264
    Top = 445
  end
  object ppdDet02: TppDBPipeline
    DataSource = DM1.dsReporteDet02
    UserName = 'dDet02'
    Left = 312
    Top = 445
  end
  object ppdRem: TppDBPipeline
    DataSource = DM1.dsReporteRem
    UserName = 'dRem'
    Left = 264
    Top = 357
  end
end
