object Fcamorigencajero: TFcamorigencajero
  Left = 398
  Top = 494
  BorderStyle = bsDialog
  Caption = 'Cambio de origen del cajero'
  ClientHeight = 160
  ClientWidth = 603
  Color = 10207162
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object TGroupBox
    Left = 0
    Top = -5
    Width = 601
    Height = 129
    TabOrder = 0
    object Label1: TLabel
      Left = 9
      Top = 20
      Width = 91
      Height = 13
      Caption = 'Seleccione cajero :'
    end
    object Label2: TLabel
      Left = 97
      Top = 46
      Width = 103
      Height = 13
      Caption = 'Oficina origen actual :'
    end
    object dblcdcajero: TwwDBLookupComboDlg
      Left = 105
      Top = 16
      Width = 98
      Height = 21
      GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
      GridColor = clWhite
      GridTitleAlignment = taLeftJustify
      Caption = 'Lookup'
      MaxWidth = 0
      MaxHeight = 209
      LookupTable = DM1.cdsQry2
      LookupField = 'USERID'
      TabOrder = 0
      AutoDropDown = False
      ShowButton = True
      AllowClearKey = False
      OnExit = dblcdcajeroExit
    end
    object pnldescajero: TPanel
      Left = 207
      Top = 16
      Width = 378
      Height = 23
      Enabled = False
      TabOrder = 3
      object medescajero: TMaskEdit
        Left = 1
        Top = 1
        Width = 376
        Height = 21
        TabOrder = 0
      end
    end
    object Panel1: TPanel
      Left = 207
      Top = 42
      Width = 378
      Height = 23
      Enabled = False
      TabOrder = 1
      object meoficinaactual: TMaskEdit
        Left = 1
        Top = 1
        Width = 376
        Height = 21
        TabOrder = 0
      end
    end
    object gbnuevaoficina: TGroupBox
      Left = 9
      Top = 72
      Width = 422
      Height = 46
      Caption = ' Seleccione nueva oficina '
      TabOrder = 2
      object dblcdoficina: TwwDBLookupComboDlg
        Left = 13
        Top = 17
        Width = 47
        Height = 21
        GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
        GridColor = clWhite
        GridTitleAlignment = taLeftJustify
        Caption = 'Lookup'
        MaxWidth = 0
        MaxHeight = 209
        LookupTable = DM1.cdsQry3
        LookupField = 'ORIGEN'
        TabOrder = 0
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        OnExit = dblcdoficinaExit
      end
      object Panel2: TPanel
        Left = 65
        Top = 17
        Width = 344
        Height = 23
        TabOrder = 1
        object meoficinanueva: TMaskEdit
          Left = 1
          Top = 1
          Width = 342
          Height = 21
          Enabled = False
          TabOrder = 0
        end
      end
    end
  end
  object btngrabar: TBitBtn
    Left = 436
    Top = 128
    Width = 80
    Height = 28
    Caption = 'Grabar'
    TabOrder = 1
    OnClick = btngrabarClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
      7700333333337777777733333333008088003333333377F73377333333330088
      88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
      000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
      FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
      99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
      99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
      99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
      93337FFFF7737777733300000033333333337777773333333333}
    NumGlyphs = 2
  end
  object btnsalir: TBitBtn
    Left = 522
    Top = 128
    Width = 80
    Height = 28
    Caption = 'Salir'
    TabOrder = 2
    OnClick = btnsalirClick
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
end
