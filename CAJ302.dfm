object fSupControl: TfSupControl
  Left = 207
  Top = 54
  Cursor = crHandPoint
  BorderStyle = bsSingle
  Caption = 'Supervisi'#243'n y Control de Cajas a Nivel Nacional'
  ClientHeight = 624
  ClientWidth = 1075
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 114
    Top = 26
    Width = 109
    Height = 18
    AutoSize = False
    Caption = 'DICIEMBRE'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Comic Sans MS'
    Font.Style = []
    ParentFont = False
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1075
    Height = 589
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = 'Por D'#237'a'
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1067
        Height = 64
        Align = alTop
        TabOrder = 0
        object Label3: TLabel
          Left = 10
          Top = 1
          Width = 47
          Height = 13
          AutoSize = False
          Caption = 'Fecha'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl01: TLabel
          Left = 784
          Top = 45
          Width = 238
          Height = 13
          Alignment = taCenter
          AutoSize = False
          Caption = 'Apertura y Cierre'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Shape3: TShape
          Left = 254
          Top = 35
          Width = 21
          Height = 22
          Brush.Color = clRed
        end
        object Label11: TLabel
          Left = 278
          Top = 40
          Width = 85
          Height = 13
          AutoSize = False
          Caption = 'No Aperturada(S)'
        end
        object Shape2: TShape
          Left = 376
          Top = 35
          Width = 21
          Height = 22
          Brush.Color = 25600
        end
        object Label9: TLabel
          Left = 400
          Top = 40
          Width = 68
          Height = 13
          AutoSize = False
          Caption = 'Aperturada(S)'
        end
        object Shape1: TShape
          Left = 479
          Top = 35
          Width = 21
          Height = 22
          Brush.Color = clPurple
        end
        object Label10: TLabel
          Left = 503
          Top = 41
          Width = 56
          Height = 13
          AutoSize = False
          Caption = 'Cerrada(S)'
        end
        object Label8: TLabel
          Left = 779
          Top = 30
          Width = 254
          Height = 13
          Alignment = taCenter
          AutoSize = False
          Caption = 'Ingresos Por Pagos de Cuotas en Efectivo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 5
          Top = 47
          Width = 212
          Height = 13
          AutoSize = False
          Caption = 'Apertura y Cierre'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl1: TLabel
          Left = 256
          Top = 39
          Width = 16
          Height = 13
          Alignment = taCenter
          AutoSize = False
          Caption = '5'
          Color = clRed
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 379
          Top = 39
          Width = 17
          Height = 13
          Alignment = taCenter
          AutoSize = False
          Caption = '5'
          Color = 25600
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object lbl3: TLabel
          Left = 480
          Top = 40
          Width = 18
          Height = 13
          Alignment = taCenter
          AutoSize = False
          Caption = '5'
          Color = clPurple
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
        object DtpFecDia: TDateTimePicker
          Left = 8
          Top = 15
          Width = 92
          Height = 24
          CalColors.TextColor = clBtnText
          Date = 37814.561222696760000000
          Time = 37814.561222696760000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = DtpFecDiaChange
        end
        object BitMostrar01: TBitBtn
          Left = 107
          Top = 16
          Width = 81
          Height = 25
          Caption = 'Mostrar'
          TabOrder = 1
          OnClick = BitMostrar01Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            33033333333333333F7F3333333333333000333333333333F777333333333333
            000333333333333F777333333333333000333333333333F77733333333333300
            033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
            33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
            3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
            33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
            333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
            333333773FF77333333333370007333333333333777333333333}
          NumGlyphs = 2
        end
      end
      object Panel3: TPanel
        Left = 0
        Top = 64
        Width = 777
        Height = 497
        Align = alLeft
        Caption = 'Panel3'
        TabOrder = 1
        object dbgPag01b: TwwDBGrid
          Left = 1
          Top = 1
          Width = 775
          Height = 495
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'OFDESNOM'#9'32'#9'Origen de Operaciones'#9#9
            'APERTURA'#9'10'#9'Apertura'#9#9
            'CIERRE'#9'10'#9'Cierre'#9#9
            'ING_CUOTAS'#9'12'#9'Cuotas'#9#9
            'ING_APORTES'#9'12'#9'Aportes'#9#9
            'DESEMBOLSOS'#9'12'#9'Desembolsos'#9#9
            'ESTADO'#9'1'#9'Estado'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alClient
          DataSource = DM1.dsPag01b
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
          OnDrawDataCell = dbgPag01bDrawDataCell
          PaintOptions.AlternatingRowColor = clBlack
          PaintOptions.ActiveRecordColor = clInfoBk
        end
      end
      object Panel4: TPanel
        Left = 777
        Top = 64
        Width = 290
        Height = 497
        Align = alClient
        Caption = 'Panel4'
        TabOrder = 2
        object dbgPag01a: TwwDBGrid
          Left = 1
          Top = 1
          Width = 288
          Height = 495
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'ORIOPE'#9'32'#9'Origen de Operaciones'#9#9
            'PAGADO'#9'10'#9'Ingresos'#9#9
            'DEUDORES'#9'8'#9'Prestatarios'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alClient
          DataSource = DM1.dsPag01a
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Por Semanas'
      ImageIndex = 1
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 1067
        Height = 57
        Align = alTop
        TabOrder = 0
        object Label2: TLabel
          Left = 10
          Top = 6
          Width = 95
          Height = 13
          AutoSize = False
          Caption = 'Fecha De Inicio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label1: TLabel
          Left = 126
          Top = 6
          Width = 83
          Height = 13
          AutoSize = False
          Caption = 'Fecha De Fin'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DtpFecIni: TDateTimePicker
          Left = 10
          Top = 22
          Width = 92
          Height = 24
          CalColors.TextColor = clBtnText
          Date = 37814.561222696760000000
          Time = 37814.561222696760000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = DtpFecIniChange
        end
        object DtpFecFin: TDateTimePicker
          Left = 123
          Top = 21
          Width = 92
          Height = 24
          CalColors.TextColor = clBtnText
          Date = 37814.561222696760000000
          Time = 37814.561222696760000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnChange = DtpFecFinChange
        end
        object BitMostrar02: TBitBtn
          Left = 223
          Top = 21
          Width = 81
          Height = 25
          Caption = 'Mostrar'
          TabOrder = 2
          OnClick = BitMostrar02Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            33033333333333333F7F3333333333333000333333333333F777333333333333
            000333333333333F777333333333333000333333333333F77733333333333300
            033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
            33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
            3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
            33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
            333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
            333333773FF77333333333370007333333333333777333333333}
          NumGlyphs = 2
        end
      end
      object Panel6: TPanel
        Left = 0
        Top = 57
        Width = 489
        Height = 504
        Align = alLeft
        Caption = 'Panel6'
        TabOrder = 1
        object dbgPag02a: TwwDBGrid
          Left = 1
          Top = 1
          Width = 487
          Height = 232
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'SEMANA'#9'32'#9'Semanas'#9#9
            'PAGADO'#9'15'#9'Ingresos'#9#9
            'DEUDORES'#9'8'#9'Prestatarios'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alTop
          DataSource = DM1.dsPag02a
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
        object dbgPag02c: TwwDBGrid
          Left = 1
          Top = 255
          Width = 487
          Height = 248
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'ORIOPE'#9'32'#9'Origen de Operaciones'#9#9
            'PAGADO'#9'15'#9'Ingresos'#9#9
            'DEUDORES'#9'8'#9'Prestatarios'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alClient
          DataSource = DM1.dsPag02c
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 1
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
        end
        object Panel7: TPanel
          Left = 1
          Top = 233
          Width = 487
          Height = 22
          Align = alTop
          TabOrder = 2
        end
      end
      object Panel8: TPanel
        Left = 489
        Top = 57
        Width = 578
        Height = 504
        Align = alClient
        Caption = 'Panel8'
        TabOrder = 2
        object dbgPag02b: TwwDBGrid
          Left = 1
          Top = 7
          Width = 576
          Height = 496
          Cursor = crHandPoint
          DisableThemesInTitle = False
          Selected.Strings = (
            'ORIOPE'#9'32'#9'Origen de Operaciones'#9#9
            'SEMANA'#9'32'#9'Semanas'#9#9
            'PAGADO'#9'15'#9'Ingresos'#9#9
            'DEUDORES'#9'8'#9'Prestatarios'#9#9)
          IniAttributes.Delimiter = ';;'
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Align = alClient
          DataSource = DM1.dsPag02b
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
          ParentFont = False
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = 'Arial'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
          GroupFieldName = 'ORIOPE'
        end
        object Panel9: TPanel
          Left = 1
          Top = 1
          Width = 576
          Height = 6
          Align = alTop
          TabOrder = 1
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Por Meses'
      ImageIndex = 2
      object PageControl2: TPageControl
        Left = 0
        Top = 48
        Width = 1067
        Height = 513
        ActivePage = TabSheet4
        Align = alClient
        TabOrder = 0
        object TabSheet4: TTabSheet
          Caption = 'Datos y Gr'#225'fico'
          object Splitter1: TSplitter
            Left = 465
            Top = 0
            Width = 13
            Height = 485
            Beveled = True
            Color = clScrollBar
            MinSize = 480
            ParentColor = False
          end
          object dbgPag03a: TwwDBGrid
            Left = 0
            Top = 0
            Width = 465
            Height = 485
            Cursor = crHandPoint
            DisableThemesInTitle = False
            Selected.Strings = (
              'ORIGEN'#9'25'#9'Origen de Operaciones'#9#9
              'PAGADO01'#9'12'#9'Ingresos'#9'F'#9'MES 1'
              'DEUDORES01'#9'5'#9'Deudores'#9'F'#9'MES 1'
              'PAGADO02'#9'12'#9'Ingresos'#9'F'#9'MES 2'
              'DEUDORES02'#9'5'#9'Deudores'#9'F'#9'MES 2')
            IniAttributes.Delimiter = ';;'
            TitleColor = clBtnFace
            FixedCols = 0
            ShowHorzScrollBar = True
            Align = alLeft
            DataSource = DM1.dsPag03a
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter]
            ParentFont = False
            TabOrder = 0
            TitleAlignment = taLeftJustify
            TitleFont.Charset = ANSI_CHARSET
            TitleFont.Color = clBlack
            TitleFont.Height = -12
            TitleFont.Name = 'Arial'
            TitleFont.Style = []
            TitleLines = 2
            TitleButtons = False
          end
          object ScrollBox1: TScrollBox
            Left = 478
            Top = 0
            Width = 581
            Height = 485
            Align = alClient
            TabOrder = 1
            object DBChart01: TDBChart
              Left = 0
              Top = 0
              Width = 577
              Height = 481
              Cursor = crHandPoint
              BackWall.Brush.Color = clWhite
              BackWall.Brush.Style = bsClear
              BackWall.Color = clWhite
              BottomWall.Brush.Color = clWhite
              BottomWall.Brush.Style = bsClear
              Gradient.Direction = gdBottomTop
              Gradient.EndColor = clWhite
              Gradient.Visible = True
              Title.Font.Charset = DEFAULT_CHARSET
              Title.Font.Color = clBlack
              Title.Font.Height = -13
              Title.Font.Name = 'Arial'
              Title.Font.Style = [fsBold]
              Title.Text.Strings = (
                '')
              BackColor = clWhite
              BottomAxis.LabelsAngle = 90
              BottomAxis.LabelsFont.Charset = ANSI_CHARSET
              BottomAxis.LabelsFont.Color = clBlack
              BottomAxis.LabelsFont.Height = -11
              BottomAxis.LabelsFont.Name = 'Arial'
              BottomAxis.LabelsFont.Style = [fsBold]
              LeftAxis.ExactDateTime = False
              LeftAxis.Increment = 1.000000000000000000
              LeftAxis.LabelsFont.Charset = DEFAULT_CHARSET
              LeftAxis.LabelsFont.Color = clBlack
              LeftAxis.LabelsFont.Height = -11
              LeftAxis.LabelsFont.Name = 'Arial'
              LeftAxis.LabelsFont.Style = [fsBold]
              Legend.Alignment = laBottom
              Legend.Visible = False
              View3D = False
              Align = alClient
              Color = clWindow
              TabOrder = 0
              OnMouseMove = DBChart01MouseMove
            end
          end
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1067
        Height = 48
        Align = alTop
        TabOrder = 1
        object lblNomMes01: TLabel
          Left = 111
          Top = 23
          Width = 95
          Height = 18
          AutoSize = False
          Caption = 'DICIEMBRE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
        end
        object lblNomMes02: TLabel
          Left = 323
          Top = 24
          Width = 92
          Height = 18
          AutoSize = False
          Caption = 'DICIEMBRE'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          ParentFont = False
        end
        object BitBarraV: TSpeedButton
          Left = 1190
          Top = 16
          Width = 24
          Height = 24
          Cursor = crHandPoint
          Hint = 'Barra'
          Flat = True
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300030003
            0003333377737773777333333333333333333FFFFFFFFFFFFFFF770000000000
            0000777777777777777733039993BBB3CCC3337F737F737F737F37039993BBB3
            CCC3377F737F737F737F33039993BBB3CCC33F7F737F737F737F77079997BBB7
            CCC77777737773777377330399930003CCC3337F737F7773737F370399933333
            CCC3377F737F3333737F330399933333CCC33F7F737FFFFF737F770700077777
            CCC77777777777777377330333333333CCC3337F33333333737F370333333333
            0003377F33333333777333033333333333333F7FFFFFFFFFFFFF770777777777
            7777777777777777777733333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = BitBarraVClick
        end
        object BitLinea: TSpeedButton
          Left = 1161
          Top = 16
          Width = 24
          Height = 24
          Cursor = crHandPoint
          Hint = 'Linea'
          Flat = True
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337333733373
            3373337F3F7F3F7F3F7F33737373737373733F7F7F7F7F7F7F7F770000000000
            000077777777777777773303333333333333337FF333333F33333709333333C3
            333337773F3FF373F333330393993C3C33333F7F7F77F7F7FFFF77079797977C
            77777777777777777777330339339333C333337FF73373F37F33370C333C3933
            933337773F3737F37FF33303C3C33939C9333F7F7F7FF7F777FF7707C7C77797
            7C97777777777777777733033C3333333C33337F37F33333373F37033C333333
            33C3377F37333333337333033333333333333F7FFFFFFFFFFFFF770777777777
            7777777777777777777733333333333333333333333333333333}
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = BitLineaClick
        end
        object BitBarraH: TSpeedButton
          Left = 1221
          Top = 16
          Width = 24
          Height = 24
          Cursor = crHandPoint
          Hint = 'Barra'
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000C40E0000C40E00000000000000000000FFFFFF000000
            FFFFFFFFFFFFC0C0C0FFFFFFFFFFFFC0C0C0FFFFFFFFFFFFC0C0C0FFFFFFFFFF
            FFC0C0C0FFFFFFFFFFFFFFFFFF00000000800000800000800000800000800000
            8000008000008000008000008000FFFFFFC0C0C0FFFFFFFFFFFF000000000000
            008000008000008000008000008000008000008000008000008000008000C0C0
            C0C0C0C0C0C0C0C0C0C0FFFFFF00000000800000800000000000430000800000
            8000008000008000008000008000FFFFFFC0C0C0FFFFFFFFFFFFFFFFFF000000
            FF00FFFF00FF850085A800A8FF00FFFF00FFFF00FFFFFFFFC0C0C0FFFFFFFFFF
            FFC0C0C0FFFFFFFFFFFF000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF
            00FFFF00FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFF000000
            FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFFFC0C0C0FFFFFFFFFF
            FFC0C0C0FFFFFFFFFFFFFFFFFF000000FF0000FF0000FF0000FF0000FF0000FF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFF000000000000
            FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF00
            00FF0000C0C0C0C0C0C0FFFFFF000000FF0000FF0000FF0000FF0000FF0000FF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFF000000
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFF
            FFC0C0C0FFFFFFFFFFFF0000000000000000FF0000FF0000FF0000FF0000FF00
            00FF0000FF0000FF0000FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFF000000
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFF
            FFC0C0C0FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFC0C0C0FFFFFFFFFFFFC0
            C0C0FFFFFFFFFFFFC0C0C0FFFFFFFFFFFFC0C0C0FFFFFFFFFFFF000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFF00
            0000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFF}
          ParentShowHint = False
          ShowHint = True
          OnClick = BitBarraHClick
        end
        object Shape6: TShape
          Left = 856
          Top = 3
          Width = 166
          Height = 21
        end
        object Shape4: TShape
          Left = 860
          Top = 5
          Width = 44
          Height = 17
          Brush.Color = 3947775
        end
        object Label4: TLabel
          Left = 864
          Top = 7
          Width = 37
          Height = 11
          AutoSize = False
          Caption = 'Mes 1'
          Color = 3947775
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Shape7: TShape
          Left = 856
          Top = 25
          Width = 166
          Height = 21
        end
        object Shape5: TShape
          Left = 860
          Top = 27
          Width = 44
          Height = 17
          Brush.Color = 16744448
        end
        object Label5: TLabel
          Left = 864
          Top = 30
          Width = 38
          Height = 12
          AutoSize = False
          Caption = 'Mes 2'
          Color = 16744448
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object lblSerie01: TLabel
          Left = 908
          Top = 7
          Width = 98
          Height = 13
          AutoSize = False
          Caption = 'lblSerie01'
          Color = clWhite
          ParentColor = False
        end
        object lblSerie02: TLabel
          Left = 908
          Top = 29
          Width = 98
          Height = 13
          AutoSize = False
          Caption = 'lblSerie01'
          Color = clWhite
          ParentColor = False
        end
        object dbsAnoIni01: TwwDBSpinEdit
          Left = 6
          Top = 19
          Width = 59
          Height = 26
          Increment = 1.000000000000000000
          MaxValue = 2050.000000000000000000
          MinValue = 2004.000000000000000000
          Value = 2004.000000000000000000
          AutoFillDate = False
          AutoSelect = False
          AutoSize = False
          BorderStyle = bsNone
          Color = 10207162
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          Frame.Enabled = True
          Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
          LimitEditRect = True
          MaxLength = 4
          ParentFont = False
          TabOrder = 0
          UnboundDataType = wwDefault
          OnChange = dbsAnoIni01Change
        end
        object dbsMesIni01: TwwDBSpinEdit
          Left = 70
          Top = 19
          Width = 35
          Height = 26
          Increment = 1.000000000000000000
          MaxValue = 12.000000000000000000
          MinValue = 1.000000000000000000
          Value = 1.000000000000000000
          AutoFillDate = False
          AutoSelect = False
          AutoSize = False
          BorderStyle = bsNone
          Color = 10207162
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          Frame.Enabled = True
          Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
          LimitEditRect = True
          MaxLength = 2
          ParentFont = False
          TabOrder = 1
          UnboundDataType = wwDefault
          UsePictureMask = False
          OnChange = dbsMesIni01Change
          OnKeyPress = dbsMesIni01KeyPress
        end
        object dbsAnoIni02: TwwDBSpinEdit
          Left = 219
          Top = 19
          Width = 59
          Height = 26
          Increment = 1.000000000000000000
          MaxValue = 2050.000000000000000000
          MinValue = 2004.000000000000000000
          Value = 2004.000000000000000000
          AutoFillDate = False
          AutoSelect = False
          AutoSize = False
          BorderStyle = bsNone
          Color = 10207162
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          Frame.Enabled = True
          Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
          LimitEditRect = True
          MaxLength = 4
          ParentFont = False
          TabOrder = 2
          UnboundDataType = wwDefault
          OnChange = dbsAnoIni02Change
        end
        object dbsMesIni02: TwwDBSpinEdit
          Left = 283
          Top = 19
          Width = 35
          Height = 26
          Increment = 1.000000000000000000
          MaxValue = 12.000000000000000000
          MinValue = 1.000000000000000000
          Value = 1.000000000000000000
          AutoFillDate = False
          AutoSelect = False
          AutoSize = False
          BorderStyle = bsNone
          Color = 10207162
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Comic Sans MS'
          Font.Style = []
          Frame.Enabled = True
          Frame.NonFocusBorders = [efRightBorder, efBottomBorder]
          LimitEditRect = True
          MaxLength = 2
          ParentFont = False
          TabOrder = 3
          UnboundDataType = wwDefault
          UsePictureMask = False
          OnChange = dbsMesIni02Change
          OnKeyPress = dbsMesIni02KeyPress
        end
        object BitMostrar03: TBitBtn
          Left = 625
          Top = 17
          Width = 81
          Height = 25
          Caption = 'Mostrar'
          TabOrder = 4
          OnClick = BitMostrar03Click
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000130B0000130B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
            33033333333333333F7F3333333333333000333333333333F777333333333333
            000333333333333F777333333333333000333333333333F77733333333333300
            033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
            33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
            3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
            33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
            333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
            333333773FF77333333333370007333333333333777333333333}
          NumGlyphs = 2
        end
        object chkValores: TCheckBox
          Left = 523
          Top = 25
          Width = 59
          Height = 17
          Caption = 'Valores'
          TabOrder = 5
          OnClick = chkValoresClick
        end
        object rdb01: TRadioButton
          Left = 432
          Top = 10
          Width = 57
          Height = 17
          Caption = 'Soles'
          Checked = True
          TabOrder = 6
          TabStop = True
          OnClick = rdb01Click
        end
        object rdb02: TRadioButton
          Left = 432
          Top = 26
          Width = 83
          Height = 17
          Caption = 'Prestatarios'
          TabOrder = 7
          OnClick = rdb02Click
        end
      end
    end
  end
  object pnlBotones: TPanel
    Left = 0
    Top = 589
    Width = 1075
    Height = 35
    Align = alBottom
    Color = 10207162
    TabOrder = 1
    object z2bbtnSalir: TfcShapeBtn
      Left = 1174
      Top = 6
      Width = 84
      Height = 25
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
      TabOrder = 0
      TabStop = True
      TextOptions.Alignment = taCenter
      TextOptions.VAlignment = vaVCenter
      OnClick = z2bbtnSalirClick
    end
    object BitExporta: TBitBtn
      Left = 1077
      Top = 6
      Width = 86
      Height = 25
      Caption = 'Exportar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = BitExportaClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
      Spacing = 10
    end
  end
end
