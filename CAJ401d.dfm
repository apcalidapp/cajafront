object fRDesEfe: TfRDesEfe
  Left = 259
  Top = 177
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Egresos'
  ClientHeight = 408
  ClientWidth = 705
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
  DesignSize = (
    705
    408)
  PixelsPerInch = 96
  TextHeight = 13
  object gbCtrlOto: TGroupBox
    Left = 1
    Top = 1
    Width = 688
    Height = 122
    Caption = ' Desembolso en Efectivo '
    TabOrder = 0
    object Label2: TLabel
      Left = 6
      Top = 14
      Width = 72
      Height = 13
      Caption = 'Fecha de inicio'
    end
    object Label1: TLabel
      Left = 104
      Top = 14
      Width = 59
      Height = 13
      Caption = 'Fecha de fin'
    end
    object LblUsuarios: TLabel
      Left = 7
      Top = 60
      Width = 41
      Height = 13
      Caption = 'Usuarios'
    end
    object Label3: TLabel
      Left = 201
      Top = 14
      Width = 108
      Height = 13
      Caption = 'Origen de  desembolso'
    end
    object DBLUsuarios: TwwDBLookupCombo
      Left = 7
      Top = 76
      Width = 130
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      CharCase = ecUpperCase
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'USERID'#9'15'#9'Usuarios'#9'F')
      LookupTable = DM1.cdsCtasBco
      LookupField = 'USERID'
      Options = [loColLines, loRowLines]
      ParentFont = False
      TabOrder = 3
      AutoDropDown = True
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      ShowMatchText = True
      OnChange = DBLUsuariosChange
    end
    object DBLkOfiDes: TwwDBLookupCombo
      Left = 202
      Top = 32
      Width = 45
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'OFDESID'#9'2'#9'Codigo'#9'F'
        'OFDESNOM'#9'30'#9'Descripci'#243'n'#9'F')
      LookupTable = DM1.cdsOfDes
      LookupField = 'OFDESID'
      Options = [loColLines, loRowLines]
      ParentFont = False
      TabOrder = 2
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = DBLkOfiDesChange
    end
    object rgtipegr: TRadioGroup
      Left = 308
      Top = 60
      Width = 128
      Height = 51
      Caption = ' Tipo de  Egreso '
      ItemIndex = 0
      Items.Strings = (
        'Cr'#233'ditos'
        'Devoluciones')
      TabOrder = 4
      OnClick = rgtipegrClick
    end
    object rgtipaso: TRadioGroup
      Left = 448
      Top = 48
      Width = 233
      Height = 63
      Caption = ' Tipo de asociado '
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'General'
        'Activos'
        'Cesantes'
        'Contratados'
        'Administrativo')
      TabOrder = 5
      OnClick = rgtipasoClick
    end
    object btnprocesar: TBitBtn
      Left = 603
      Top = 13
      Width = 78
      Height = 28
      Caption = 'Procesar'
      TabOrder = 6
      OnClick = btnprocesarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00370777033333
        3330337F3F7F33333F3787070003333707303F737773333373F7007703333330
        700077337F3333373777887007333337007733F773F333337733700070333333
        077037773733333F7F37703707333300080737F373333377737F003333333307
        78087733FFF3337FFF7F33300033330008073F3777F33F777F73073070370733
        078073F7F7FF73F37FF7700070007037007837773777F73377FF007777700730
        70007733FFF77F37377707700077033707307F37773F7FFF7337080777070003
        3330737F3F7F777F333778080707770333333F7F737F3F7F3333080787070003
        33337F73FF737773333307800077033333337337773373333333}
      NumGlyphs = 2
    end
    object Panel1: TPanel
      Left = 252
      Top = 32
      Width = 185
      Height = 23
      Caption = 'Panel1'
      TabOrder = 7
      object EdtOfiDes: TEdit
        Left = 1
        Top = 1
        Width = 182
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
    end
    object DtpFecIni: TwwDBDateTimePicker
      Left = 6
      Top = 32
      Width = 89
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
      OnChange = DtpFecIniChange
    end
    object DtpFecFin: TwwDBDateTimePicker
      Left = 106
      Top = 32
      Width = 93
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      OnChange = DtpFecFinChange
    end
    object rgtipdes: TRadioGroup
      Left = 164
      Top = 61
      Width = 118
      Height = 50
      Caption = ' Tipo de desembolso '
      ItemIndex = 0
      Items.Strings = (
        'Efectivo'
        'Dep. en cuenta')
      TabOrder = 8
      OnClick = rgtipdesClick
    end
  end
  object dbgreporte: TwwDBGrid
    Left = 1
    Top = 127
    Width = 701
    Height = 246
    DisableThemesInTitle = False
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    DataSource = DM1.dsReporte
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgWordWrap, dgShowFooter, dgFooter3DCells]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    TitleButtons = False
  end
  object BitSalir: TBitBtn
    Left = 613
    Top = 378
    Width = 89
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = BitSalirClick
    Kind = bkClose
  end
  object BitPrint: TBitBtn
    Left = 487
    Top = 378
    Width = 89
    Height = 28
    Caption = 'Imprimir'
    TabOrder = 3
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
  object BitExporta: TBitBtn
    Left = 395
    Top = 378
    Width = 89
    Height = 28
    Anchors = [akTop, akRight]
    Caption = 'Exportar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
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
  object DBGrid: TDBGrid
    Left = 96
    Top = 163
    Width = 17
    Height = 25
    DataSource = DM1.dsReporte
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object ppDBDesEfe: TppBDEPipeline
    DataSource = DM1.dsReporte
    UserName = 'DBDesEfe'
    Left = 17
    Top = 161
    object ppDBDesEfeppField1: TppField
      FieldAlias = 'ASOID'
      FieldName = 'ASOID'
      FieldLength = 0
      DisplayWidth = 0
      Position = 0
    end
    object ppDBDesEfeppField2: TppField
      FieldAlias = 'ASOCODMOD'
      FieldName = 'ASOCODMOD'
      FieldLength = 10
      DisplayWidth = 10
      Position = 1
    end
    object ppDBDesEfeppField3: TppField
      FieldAlias = 'ASOCODAUX'
      FieldName = 'ASOCODAUX'
      FieldLength = 6
      DisplayWidth = 6
      Position = 2
    end
    object ppDBDesEfeppField4: TppField
      FieldAlias = 'ASOCODPAGO'
      FieldName = 'ASOCODPAGO'
      FieldLength = 25
      DisplayWidth = 25
      Position = 3
    end
    object ppDBDesEfeppField5: TppField
      FieldAlias = 'ASOAPEPAT'
      FieldName = 'ASOAPEPAT'
      FieldLength = 30
      DisplayWidth = 30
      Position = 4
    end
    object ppDBDesEfeppField6: TppField
      FieldAlias = 'ASOAPEMAT'
      FieldName = 'ASOAPEMAT'
      FieldLength = 30
      DisplayWidth = 30
      Position = 5
    end
    object ppDBDesEfeppField7: TppField
      FieldAlias = 'ASONOMBRES'
      FieldName = 'ASONOMBRES'
      FieldLength = 30
      DisplayWidth = 30
      Position = 6
    end
    object ppDBDesEfeppField8: TppField
      FieldAlias = 'ASOAPENOM'
      FieldName = 'ASOAPENOM'
      FieldLength = 90
      DisplayWidth = 90
      Position = 7
    end
    object ppDBDesEfeppField9: TppField
      FieldAlias = 'USEID'
      FieldName = 'USEID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 8
    end
    object ppDBDesEfeppField10: TppField
      FieldAlias = 'UPROID'
      FieldName = 'UPROID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 9
    end
    object ppDBDesEfeppField11: TppField
      FieldAlias = 'UPAGOID'
      FieldName = 'UPAGOID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 10
    end
    object ppDBDesEfeppField12: TppField
      FieldAlias = 'ASORESNOM'
      FieldName = 'ASORESNOM'
      FieldLength = 15
      DisplayWidth = 15
      Position = 11
    end
    object ppDBDesEfeppField13: TppField
      FieldAlias = 'ASOFRESNOM'
      FieldName = 'ASOFRESNOM'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 12
    end
    object ppDBDesEfeppField14: TppField
      FieldAlias = 'RESID'
      FieldName = 'RESID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 13
    end
    object ppDBDesEfeppField15: TppField
      FieldAlias = 'REGPENID'
      FieldName = 'REGPENID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 14
    end
    object ppDBDesEfeppField16: TppField
      FieldAlias = 'ASOSITID'
      FieldName = 'ASOSITID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 15
    end
    object ppDBDesEfeppField17: TppField
      FieldAlias = 'ASOFACT'
      FieldName = 'ASOFACT'
      FieldLength = 1
      DisplayWidth = 1
      Position = 16
    end
    object ppDBDesEfeppField18: TppField
      FieldAlias = 'ASOTIPID'
      FieldName = 'ASOTIPID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 17
    end
    object ppDBDesEfeppField19: TppField
      FieldAlias = 'VIAID'
      FieldName = 'VIAID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 18
    end
    object ppDBDesEfeppField20: TppField
      FieldAlias = 'VIANOMBRE'
      FieldName = 'VIANOMBRE'
      FieldLength = 60
      DisplayWidth = 60
      Position = 19
    end
    object ppDBDesEfeppField21: TppField
      FieldAlias = 'ASONUMDIR'
      FieldName = 'ASONUMDIR'
      FieldLength = 5
      DisplayWidth = 5
      Position = 20
    end
    object ppDBDesEfeppField22: TppField
      FieldAlias = 'ASOFDPTO'
      FieldName = 'ASOFDPTO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 21
    end
    object ppDBDesEfeppField23: TppField
      FieldAlias = 'ASODPTO'
      FieldName = 'ASODPTO'
      FieldLength = 5
      DisplayWidth = 5
      Position = 22
    end
    object ppDBDesEfeppField24: TppField
      FieldAlias = 'ZONAID'
      FieldName = 'ZONAID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 23
    end
    object ppDBDesEfeppField25: TppField
      FieldAlias = 'ZONANOMB'
      FieldName = 'ZONANOMB'
      FieldLength = 60
      DisplayWidth = 60
      Position = 24
    end
    object ppDBDesEfeppField26: TppField
      FieldAlias = 'UBIGEOID'
      FieldName = 'UBIGEOID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 25
    end
    object ppDBDesEfeppField27: TppField
      FieldAlias = 'DPTOID'
      FieldName = 'DPTOID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 26
    end
    object ppDBDesEfeppField28: TppField
      FieldAlias = 'PAISID'
      FieldName = 'PAISID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 27
    end
    object ppDBDesEfeppField29: TppField
      FieldAlias = 'REFDOM'
      FieldName = 'REFDOM'
      FieldLength = 80
      DisplayWidth = 80
      Position = 28
    end
    object ppDBDesEfeppField30: TppField
      FieldAlias = 'ASOFECNAC'
      FieldName = 'ASOFECNAC'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 29
    end
    object ppDBDesEfeppField31: TppField
      FieldAlias = 'ASOTELF1'
      FieldName = 'ASOTELF1'
      FieldLength = 20
      DisplayWidth = 20
      Position = 30
    end
    object ppDBDesEfeppField32: TppField
      FieldAlias = 'ASOTELF2'
      FieldName = 'ASOTELF2'
      FieldLength = 20
      DisplayWidth = 20
      Position = 31
    end
    object ppDBDesEfeppField33: TppField
      FieldAlias = 'TIPDOCCOD'
      FieldName = 'TIPDOCCOD'
      FieldLength = 2
      DisplayWidth = 2
      Position = 32
    end
    object ppDBDesEfeppField34: TppField
      FieldAlias = 'ASODOCNUM'
      FieldName = 'ASODOCNUM'
      FieldLength = 15
      DisplayWidth = 15
      Position = 33
    end
    object ppDBDesEfeppField35: TppField
      FieldAlias = 'ASOLIBMIL'
      FieldName = 'ASOLIBMIL'
      FieldLength = 15
      DisplayWidth = 15
      Position = 34
    end
    object ppDBDesEfeppField36: TppField
      FieldAlias = 'ASORUC'
      FieldName = 'ASORUC'
      FieldLength = 15
      DisplayWidth = 15
      Position = 35
    end
    object ppDBDesEfeppField37: TppField
      FieldAlias = 'ESTCIVID'
      FieldName = 'ESTCIVID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 36
    end
    object ppDBDesEfeppField38: TppField
      FieldAlias = 'ASOSEXO'
      FieldName = 'ASOSEXO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 37
    end
    object ppDBDesEfeppField39: TppField
      FieldAlias = 'ASOEMAIL'
      FieldName = 'ASOEMAIL'
      FieldLength = 60
      DisplayWidth = 60
      Position = 38
    end
    object ppDBDesEfeppField40: TppField
      FieldAlias = 'BANCOID'
      FieldName = 'BANCOID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 39
    end
    object ppDBDesEfeppField41: TppField
      FieldAlias = 'ASONCTA'
      FieldName = 'ASONCTA'
      FieldLength = 20
      DisplayWidth = 20
      Position = 40
    end
    object ppDBDesEfeppField42: TppField
      FieldAlias = 'SITCTA'
      FieldName = 'SITCTA'
      FieldLength = 3
      DisplayWidth = 3
      Position = 41
    end
    object ppDBDesEfeppField43: TppField
      FieldAlias = 'ASODNI'
      FieldName = 'ASODNI'
      FieldLength = 10
      DisplayWidth = 10
      Position = 42
    end
    object ppDBDesEfeppField44: TppField
      FieldAlias = 'GRAACID'
      FieldName = 'GRAACID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 43
    end
    object ppDBDesEfeppField45: TppField
      FieldAlias = 'GRAINSID'
      FieldName = 'GRAINSID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 44
    end
    object ppDBDesEfeppField46: TppField
      FieldAlias = 'PROFID'
      FieldName = 'PROFID'
      FieldLength = 3
      DisplayWidth = 3
      Position = 45
    end
    object ppDBDesEfeppField47: TppField
      FieldAlias = 'ASOFMOV'
      FieldName = 'ASOFMOV'
      FieldLength = 1
      DisplayWidth = 1
      Position = 46
    end
    object ppDBDesEfeppField48: TppField
      FieldAlias = 'ASOFLUGING'
      FieldName = 'ASOFLUGING'
      FieldLength = 1
      DisplayWidth = 1
      Position = 47
    end
    object ppDBDesEfeppField49: TppField
      FieldAlias = 'ASODIR'
      FieldName = 'ASODIR'
      FieldLength = 250
      DisplayWidth = 250
      Position = 48
    end
    object ppDBDesEfeppField50: TppField
      FieldAlias = 'USUARIO'
      FieldName = 'USUARIO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 49
    end
    object ppDBDesEfeppField51: TppField
      FieldAlias = 'HREG'
      FieldName = 'HREG'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 50
    end
    object ppDBDesEfeppField52: TppField
      FieldAlias = 'FREG'
      FieldName = 'FREG'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 51
    end
    object ppDBDesEfeppField53: TppField
      FieldAlias = 'ASOLUGEST'
      FieldName = 'ASOLUGEST'
      FieldLength = 90
      DisplayWidth = 90
      Position = 52
    end
    object ppDBDesEfeppField54: TppField
      FieldAlias = 'FECTEREST'
      FieldName = 'FECTEREST'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 53
    end
    object ppDBDesEfeppField55: TppField
      FieldAlias = 'TIEMPOEST'
      FieldName = 'TIEMPOEST'
      FieldLength = 2
      DisplayWidth = 2
      Position = 54
    end
    object ppDBDesEfeppField56: TppField
      FieldAlias = 'ASOLNACID'
      FieldName = 'ASOLNACID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 55
    end
    object ppDBDesEfeppField57: TppField
      FieldAlias = 'ASORESCESE'
      FieldName = 'ASORESCESE'
      FieldLength = 15
      DisplayWidth = 15
      Position = 56
    end
    object ppDBDesEfeppField58: TppField
      FieldAlias = 'ASOFRESCESE'
      FieldName = 'ASOFRESCESE'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 57
    end
    object ppDBDesEfeppField59: TppField
      FieldAlias = 'FGARANTE'
      FieldName = 'FGARANTE'
      FieldLength = 1
      DisplayWidth = 1
      Position = 58
    end
    object ppDBDesEfeppField60: TppField
      FieldAlias = 'ZIPID'
      FieldName = 'ZIPID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 59
    end
    object ppDBDesEfeppField61: TppField
      FieldAlias = 'CIUDID'
      FieldName = 'CIUDID'
      FieldLength = 4
      DisplayWidth = 4
      Position = 60
    end
    object ppDBDesEfeppField62: TppField
      FieldAlias = 'ARCHIVOFTP'
      FieldName = 'ARCHIVOFTP'
      FieldLength = 12
      DisplayWidth = 12
      Position = 61
    end
    object ppDBDesEfeppField63: TppField
      FieldAlias = 'CIAID'
      FieldName = 'CIAID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 62
    end
    object ppDBDesEfeppField64: TppField
      FieldAlias = 'FLAGVAR'
      FieldName = 'FLAGVAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 63
    end
    object ppDBDesEfeppField65: TppField
      FieldAlias = 'ASOAPNCRE'
      FieldName = 'ASOAPNCRE'
      FieldLength = 90
      DisplayWidth = 90
      Position = 64
    end
    object ppDBDesEfeppField66: TppField
      FieldAlias = 'FLGFSOL'
      FieldName = 'FLGFSOL'
      FieldLength = 1
      DisplayWidth = 1
      Position = 65
    end
    object ppDBDesEfeppField67: TppField
      FieldAlias = 'ESTCLF'
      FieldName = 'ESTCLF'
      FieldLength = 2
      DisplayWidth = 2
      Position = 66
    end
    object ppDBDesEfeppField68: TppField
      FieldAlias = 'OBSERVA'
      FieldName = 'OBSERVA'
      FieldLength = 40
      DisplayWidth = 40
      Position = 67
    end
    object ppDBDesEfeppField69: TppField
      FieldAlias = 'USR_CREA'
      FieldName = 'USR_CREA'
      FieldLength = 10
      DisplayWidth = 10
      Position = 68
    end
    object ppDBDesEfeppField70: TppField
      FieldAlias = 'FEC_CREA'
      FieldName = 'FEC_CREA'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 69
    end
    object ppDBDesEfeppField71: TppField
      FieldAlias = 'USR_BEN'
      FieldName = 'USR_BEN'
      FieldLength = 10
      DisplayWidth = 10
      Position = 70
    end
    object ppDBDesEfeppField72: TppField
      FieldAlias = 'FEC_BEN'
      FieldName = 'FEC_BEN'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 71
    end
    object ppDBDesEfeppField73: TppField
      FieldAlias = 'CTASER'
      FieldName = 'CTASER'
      FieldLength = 7
      DisplayWidth = 7
      Position = 72
    end
    object ppDBDesEfeppField74: TppField
      FieldAlias = 'CARGO'
      FieldName = 'CARGO'
      FieldLength = 6
      DisplayWidth = 6
      Position = 73
    end
    object ppDBDesEfeppField75: TppField
      FieldAlias = 'VARIASCUOT'
      FieldName = 'VARIASCUOT'
      FieldLength = 1
      DisplayWidth = 1
      Position = 74
    end
    object ppDBDesEfeppField76: TppField
      Alignment = taRightJustify
      FieldAlias = 'CRENCUOTA'
      FieldName = 'CRENCUOTA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 75
    end
    object ppDBDesEfeppField77: TppField
      FieldAlias = 'NFUSION'
      FieldName = 'NFUSION'
      FieldLength = 9
      DisplayWidth = 9
      Position = 76
    end
    object ppDBDesEfeppField78: TppField
      FieldAlias = 'IDIMAGE'
      FieldName = 'IDIMAGE'
      FieldLength = 7
      DisplayWidth = 7
      Position = 77
    end
    object ppDBDesEfeppField79: TppField
      FieldAlias = 'FSINLIQ'
      FieldName = 'FSINLIQ'
      FieldLength = 1
      DisplayWidth = 1
      Position = 78
    end
    object ppDBDesEfeppField80: TppField
      FieldAlias = 'ASODESCOL'
      FieldName = 'ASODESCOL'
      FieldLength = 60
      DisplayWidth = 60
      Position = 79
    end
    object ppDBDesEfeppField81: TppField
      FieldAlias = 'ASODIRCOL'
      FieldName = 'ASODIRCOL'
      FieldLength = 60
      DisplayWidth = 60
      Position = 80
    end
    object ppDBDesEfeppField82: TppField
      FieldAlias = 'ASOZIPCOL'
      FieldName = 'ASOZIPCOL'
      FieldLength = 6
      DisplayWidth = 6
      Position = 81
    end
    object ppDBDesEfeppField83: TppField
      FieldAlias = 'ASOAPEPATDNI'
      FieldName = 'ASOAPEPATDNI'
      FieldLength = 30
      DisplayWidth = 30
      Position = 82
    end
    object ppDBDesEfeppField84: TppField
      FieldAlias = 'ASOAPEMATDNI'
      FieldName = 'ASOAPEMATDNI'
      FieldLength = 30
      DisplayWidth = 30
      Position = 83
    end
    object ppDBDesEfeppField85: TppField
      FieldAlias = 'ASONOMDNI'
      FieldName = 'ASONOMDNI'
      FieldLength = 30
      DisplayWidth = 30
      Position = 84
    end
    object ppDBDesEfeppField86: TppField
      FieldAlias = 'ASOAPENOMDNI'
      FieldName = 'ASOAPENOMDNI'
      FieldLength = 90
      DisplayWidth = 90
      Position = 85
    end
    object ppDBDesEfeppField87: TppField
      FieldAlias = 'ASODESLAB'
      FieldName = 'ASODESLAB'
      FieldLength = 60
      DisplayWidth = 60
      Position = 86
    end
    object ppDBDesEfeppField88: TppField
      FieldAlias = 'ASODIRLAB'
      FieldName = 'ASODIRLAB'
      FieldLength = 60
      DisplayWidth = 60
      Position = 87
    end
    object ppDBDesEfeppField89: TppField
      FieldAlias = 'ASODPTLABID'
      FieldName = 'ASODPTLABID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 88
    end
    object ppDBDesEfeppField90: TppField
      FieldAlias = 'ASOPRVLABID'
      FieldName = 'ASOPRVLABID'
      FieldLength = 4
      DisplayWidth = 4
      Position = 89
    end
    object ppDBDesEfeppField91: TppField
      FieldAlias = 'ASODSTLABID'
      FieldName = 'ASODSTLABID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 90
    end
    object ppDBDesEfeppField92: TppField
      FieldAlias = 'ASOTELLAB'
      FieldName = 'ASOTELLAB'
      FieldLength = 12
      DisplayWidth = 12
      Position = 91
    end
    object ppDBDesEfeppField93: TppField
      FieldAlias = 'DPTNACID'
      FieldName = 'DPTNACID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 92
    end
    object ppDBDesEfeppField94: TppField
      FieldAlias = 'PRVNACID'
      FieldName = 'PRVNACID'
      FieldLength = 4
      DisplayWidth = 4
      Position = 93
    end
    object ppDBDesEfeppField95: TppField
      FieldAlias = 'DSTNACID'
      FieldName = 'DSTNACID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 94
    end
    object ppDBDesEfeppField96: TppField
      FieldAlias = 'VIALABID'
      FieldName = 'VIALABID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 95
    end
    object ppDBDesEfeppField97: TppField
      FieldAlias = 'ZONALABID'
      FieldName = 'ZONALABID'
      FieldLength = 2
      DisplayWidth = 2
      Position = 96
    end
    object ppDBDesEfeppField98: TppField
      FieldAlias = 'FECACT'
      FieldName = 'FECACT'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 97
    end
    object ppDBDesEfeppField99: TppField
      FieldAlias = 'INDICADOR'
      FieldName = 'INDICADOR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 98
    end
    object ppDBDesEfeppField100: TppField
      FieldAlias = 'CCOSID'
      FieldName = 'CCOSID'
      FieldLength = 15
      DisplayWidth = 15
      Position = 99
    end
    object ppDBDesEfeppField101: TppField
      FieldAlias = 'PASSWORD'
      FieldName = 'PASSWORD'
      FieldLength = 4
      DisplayWidth = 4
      Position = 100
    end
    object ppDBDesEfeppField102: TppField
      FieldAlias = 'CODAFP'
      FieldName = 'CODAFP'
      FieldLength = 2
      DisplayWidth = 2
      Position = 101
    end
    object ppDBDesEfeppField103: TppField
      FieldAlias = 'DESHABILITADO'
      FieldName = 'DESHABILITADO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 102
    end
    object ppDBDesEfeppField104: TppField
      FieldAlias = 'VALIDA_CI'
      FieldName = 'VALIDA_CI'
      FieldLength = 1
      DisplayWidth = 1
      Position = 103
    end
    object ppDBDesEfeppField105: TppField
      FieldAlias = 'TCREACION'
      FieldName = 'TCREACION'
      FieldLength = 2
      DisplayWidth = 2
      Position = 104
    end
    object ppDBDesEfeppField106: TppField
      FieldAlias = 'REGVERIF'
      FieldName = 'REGVERIF'
      FieldLength = 1
      DisplayWidth = 1
      Position = 105
    end
    object ppDBDesEfeppField107: TppField
      FieldAlias = 'CODMODANT'
      FieldName = 'CODMODANT'
      FieldLength = 10
      DisplayWidth = 10
      Position = 106
    end
    object ppDBDesEfeppField108: TppField
      FieldAlias = 'VALCODMODDNI'
      FieldName = 'VALCODMODDNI'
      FieldLength = 1
      DisplayWidth = 1
      Position = 107
    end
    object ppDBDesEfeppField109: TppField
      FieldAlias = 'ACTARCRENANT'
      FieldName = 'ACTARCRENANT'
      FieldLength = 1
      DisplayWidth = 1
      Position = 108
    end
    object ppDBDesEfeppField110: TppField
      FieldAlias = 'ACTARCREN'
      FieldName = 'ACTARCREN'
      FieldLength = 1
      DisplayWidth = 1
      Position = 109
    end
    object ppDBDesEfeppField111: TppField
      FieldAlias = 'REINGRESO'
      FieldName = 'REINGRESO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 110
    end
    object ppDBDesEfeppField112: TppField
      FieldAlias = 'AUTDESAPO'
      FieldName = 'AUTDESAPO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 111
    end
    object ppDBDesEfeppField113: TppField
      FieldAlias = 'FECAUTDESAPO'
      FieldName = 'FECAUTDESAPO'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 112
    end
    object ppDBDesEfeppField114: TppField
      FieldAlias = 'USUREGAUTDESAPO'
      FieldName = 'USUREGAUTDESAPO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 113
    end
    object ppDBDesEfeppField115: TppField
      FieldAlias = 'OFIREGAUTDESAPO'
      FieldName = 'OFIREGAUTDESAPO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 114
    end
    object ppDBDesEfeppField116: TppField
      FieldAlias = 'CODMODAUTDESAPO'
      FieldName = 'CODMODAUTDESAPO'
      FieldLength = 3
      DisplayWidth = 3
      Position = 115
    end
    object ppDBDesEfeppField117: TppField
      FieldAlias = 'CODARCHIVO'
      FieldName = 'CODARCHIVO'
      FieldLength = 21
      DisplayWidth = 21
      Position = 116
    end
    object ppDBDesEfeppField118: TppField
      FieldAlias = 'GENCODBAR'
      FieldName = 'GENCODBAR'
      FieldLength = 1
      DisplayWidth = 1
      Position = 117
    end
    object ppDBDesEfeppField119: TppField
      FieldAlias = 'ENVAUTDES'
      FieldName = 'ENVAUTDES'
      FieldLength = 6
      DisplayWidth = 6
      Position = 118
    end
    object ppDBDesEfeppField120: TppField
      FieldAlias = 'CORENVAUTDES'
      FieldName = 'CORENVAUTDES'
      FieldLength = 5
      DisplayWidth = 5
      Position = 119
    end
    object ppDBDesEfeppField121: TppField
      FieldAlias = 'CODTIPLUG'
      FieldName = 'CODTIPLUG'
      FieldLength = 2
      DisplayWidth = 2
      Position = 120
    end
    object ppDBDesEfeppField122: TppField
      FieldAlias = 'NUMDIRVIV'
      FieldName = 'NUMDIRVIV'
      FieldLength = 6
      DisplayWidth = 6
      Position = 121
    end
    object ppDBDesEfeppField123: TppField
      FieldAlias = 'NUMMANVIV'
      FieldName = 'NUMMANVIV'
      FieldLength = 3
      DisplayWidth = 3
      Position = 122
    end
    object ppDBDesEfeppField124: TppField
      FieldAlias = 'NUMLOTVIV'
      FieldName = 'NUMLOTVIV'
      FieldLength = 3
      DisplayWidth = 3
      Position = 123
    end
    object ppDBDesEfeppField125: TppField
      FieldAlias = 'DESINTVIV'
      FieldName = 'DESINTVIV'
      FieldLength = 12
      DisplayWidth = 12
      Position = 124
    end
    object ppDBDesEfeppField126: TppField
      FieldAlias = 'DESREFVIV'
      FieldName = 'DESREFVIV'
      FieldLength = 65
      DisplayWidth = 65
      Position = 125
    end
    object ppDBDesEfeppField127: TppField
      FieldAlias = 'CODURBVIV'
      FieldName = 'CODURBVIV'
      FieldLength = 2
      DisplayWidth = 2
      Position = 126
    end
    object ppDBDesEfeppField128: TppField
      FieldAlias = 'DESURBVIV'
      FieldName = 'DESURBVIV'
      FieldLength = 50
      DisplayWidth = 50
      Position = 127
    end
    object ppDBDesEfeppField129: TppField
      FieldAlias = 'NUMETAVIV'
      FieldName = 'NUMETAVIV'
      FieldLength = 6
      DisplayWidth = 6
      Position = 128
    end
    object ppDBDesEfeppField130: TppField
      FieldAlias = 'DESETAVIV'
      FieldName = 'DESETAVIV'
      FieldLength = 50
      DisplayWidth = 50
      Position = 129
    end
    object ppDBDesEfeppField131: TppField
      FieldAlias = 'NUMINTVIV'
      FieldName = 'NUMINTVIV'
      FieldLength = 8
      DisplayWidth = 8
      Position = 130
    end
    object ppDBDesEfeppField132: TppField
      FieldAlias = 'NOMDIRVIV'
      FieldName = 'NOMDIRVIV'
      FieldLength = 45
      DisplayWidth = 45
      Position = 131
    end
    object ppDBDesEfeppField133: TppField
      FieldAlias = 'ANOENV'
      FieldName = 'ANOENV'
      FieldLength = 4
      DisplayWidth = 4
      Position = 132
    end
    object ppDBDesEfeppField134: TppField
      FieldAlias = 'ENVIO'
      FieldName = 'ENVIO'
      FieldLength = 4
      DisplayWidth = 4
      Position = 133
    end
    object ppDBDesEfeppField135: TppField
      FieldAlias = 'CODOTRDOCIDE'
      FieldName = 'CODOTRDOCIDE'
      FieldLength = 2
      DisplayWidth = 2
      Position = 134
    end
    object ppDBDesEfeppField136: TppField
      FieldAlias = 'NUMOTRDOCIDE'
      FieldName = 'NUMOTRDOCIDE'
      FieldLength = 15
      DisplayWidth = 15
      Position = 135
    end
    object ppDBDesEfeppField137: TppField
      FieldAlias = 'CODMOTDESTAPO'
      FieldName = 'CODMOTDESTAPO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 136
    end
    object ppDBDesEfeppField138: TppField
      FieldAlias = 'AUTDESCUO'
      FieldName = 'AUTDESCUO'
      FieldLength = 1
      DisplayWidth = 1
      Position = 137
    end
    object ppDBDesEfeppField139: TppField
      FieldAlias = 'FECAUTDESCUO'
      FieldName = 'FECAUTDESCUO'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 138
    end
    object ppDBDesEfeppField140: TppField
      FieldAlias = 'USUREGAUTDESCUO'
      FieldName = 'USUREGAUTDESCUO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 139
    end
    object ppDBDesEfeppField141: TppField
      FieldAlias = 'OFIREGAUTDESCUO'
      FieldName = 'OFIREGAUTDESCUO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 140
    end
    object ppDBDesEfeppField142: TppField
      FieldAlias = 'CODMODAUTDESCUO'
      FieldName = 'CODMODAUTDESCUO'
      FieldLength = 3
      DisplayWidth = 3
      Position = 141
    end
    object ppDBDesEfeppField143: TppField
      FieldAlias = 'MDFASODIR'
      FieldName = 'MDFASODIR'
      FieldLength = 250
      DisplayWidth = 250
      Position = 142
    end
    object ppDBDesEfeppField144: TppField
      FieldAlias = 'MDFZIPID'
      FieldName = 'MDFZIPID'
      FieldLength = 6
      DisplayWidth = 6
      Position = 143
    end
    object ppDBDesEfeppField145: TppField
      FieldAlias = 'MDFCNTREG'
      FieldName = 'MDFCNTREG'
      FieldLength = 1
      DisplayWidth = 1
      Position = 144
    end
    object ppDBDesEfeppField146: TppField
      FieldAlias = 'MDFUSRMOD'
      FieldName = 'MDFUSRMOD'
      FieldLength = 20
      DisplayWidth = 20
      Position = 145
    end
    object ppDBDesEfeppField147: TppField
      FieldAlias = 'MDFFECMOD'
      FieldName = 'MDFFECMOD'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 146
    end
    object ppDBDesEfeppField148: TppField
      FieldAlias = 'EMICARTA'
      FieldName = 'EMICARTA'
      FieldLength = 1
      DisplayWidth = 1
      Position = 147
    end
    object ppDBDesEfeppField149: TppField
      FieldAlias = 'DESMANVIV'
      FieldName = 'DESMANVIV'
      FieldLength = 8
      DisplayWidth = 8
      Position = 148
    end
    object ppDBDesEfeppField150: TppField
      FieldAlias = 'CODMOTDESTCUO'
      FieldName = 'CODMOTDESTCUO'
      FieldLength = 2
      DisplayWidth = 2
      Position = 149
    end
    object ppDBDesEfeppField151: TppField
      FieldAlias = 'FECACTPAD'
      FieldName = 'FECACTPAD'
      FieldLength = 0
      DataType = dtDateTime
      DisplayWidth = 18
      Position = 150
    end
  end
  object ppRepDesEfe: TppReport
    AutoStop = False
    DataPipeline = ppDBDesEfe
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Carta'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279401
    PrinterSetup.mmPaperWidth = 215900
    PrinterSetup.PaperSize = 1
    Template.FileName = 'D:\sistemas\NewSiscre\Reportes\RepDesEfe.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 62
    Top = 161
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBDesEfe'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 28575
      mmPrintPosition = 0
      object ppLabel9: TppLabel
        UserName = 'Label9'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 265
        mmTop = 0
        mmWidth = 34396
        BandType = 0
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        Caption = 'Sistema De Creditos y Cobranzas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 0
        mmTop = 4498
        mmWidth = 43656
        BandType = 0
      end
      object ppLabel11: TppLabel
        UserName = 'Label101'
        Caption = 'Fecha   :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel12: TppLabel
        UserName = 'Label102'
        Caption = 'Hora     :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel13: TppLabel
        UserName = 'Label103'
        Caption = 'Pag      :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 11113
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175684
        mmTop = 265
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175419
        mmTop = 5027
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 175684
        mmTop = 9260
        mmWidth = 1323
        BandType = 0
      end
      object ppLblTitulo: TppLabel
        UserName = 'Label11'
        AutoSize = False
        Caption = 'DESEMBOLSO EN EFECTIVO  DEL 10/06/2003    AL   13/06/2003'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 15875
        mmWidth = 183092
        BandType = 0
      end
      object ppLblCalif: TppLabel
        UserName = 'Label104'
        AutoSize = False
        Caption = 'Desembolsado Por :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 20902
        mmWidth = 183092
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 4233
      mmPrintPosition = 0
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        DataField = 'USEID'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 2646
        mmTop = 0
        mmWidth = 7938
        BandType = 4
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 11906
        mmTop = 0
        mmWidth = 19579
        BandType = 4
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        DataField = 'ASOAPENOM'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 33602
        mmTop = 0
        mmWidth = 61913
        BandType = 4
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        DataField = 'DOCUMENTO'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 117475
        mmTop = 0
        mmWidth = 16404
        BandType = 4
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        DataField = 'MONTOSOL'
        DataPipeline = ppDBDesEfe
        DisplayFormat = '###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 136525
        mmTop = 0
        mmWidth = 25400
        BandType = 4
      end
      object ppDBText7: TppDBText
        UserName = 'DBText7'
        DataField = 'HORPAGO'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 164042
        mmTop = 0
        mmWidth = 21167
        BandType = 4
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        DataField = 'ASODNI'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 96309
        mmTop = 0
        mmWidth = 19844
        BandType = 4
      end
      object ppDBText10: TppDBText
        UserName = 'DBText10'
        DataField = 'ASOTIPID'
        DataPipeline = ppDBDesEfe
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 188119
        mmTop = 265
        mmWidth = 6350
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand1: TppSummaryBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 19050
      mmPrintPosition = 0
      object ppLine3: TppLine
        UserName = 'Line3'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 0
        mmTop = 529
        mmWidth = 199496
        BandType = 7
      end
      object ppLine5: TppLine
        UserName = 'Line5'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 0
        mmTop = 12965
        mmWidth = 199232
        BandType = 7
      end
      object ppLine4: TppLine
        UserName = 'Line4'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 0
        mmTop = 14023
        mmWidth = 199496
        BandType = 7
      end
      object ppLine6: TppLine
        UserName = 'Line6'
        Pen.Style = psDot
        Weight = 0.750000000000000000
        mmHeight = 1323
        mmLeft = 0
        mmTop = 1588
        mmWidth = 199232
        BandType = 7
      end
      object ppLabel19: TppLabel
        UserName = 'Label19'
        AutoSize = False
        Caption = 'Total Desembolsado General  :   '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84931
        mmTop = 3175
        mmWidth = 49213
        BandType = 7
      end
      object ppLabel20: TppLabel
        UserName = 'Label20'
        AutoSize = False
        Caption = 'Total Movimientos General        :   '
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 84667
        mmTop = 7938
        mmWidth = 49213
        BandType = 7
      end
      object ppDBCalc3: TppDBCalc
        UserName = 'DBCalc3'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDBDesEfe
        DisplayFormat = '###,###'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DBCalcType = dcCount
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 136525
        mmTop = 7938
        mmWidth = 24606
        BandType = 7
      end
      object ppDBCalc4: TppDBCalc
        UserName = 'DBCalc4'
        DataField = 'MONTOSOL'
        DataPipeline = ppDBDesEfe
        DisplayFormat = '###,###.#0'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 4233
        mmLeft = 136525
        mmTop = 3175
        mmWidth = 24871
        BandType = 7
      end
      object ppSubReport1: TppSubReport
        UserName = 'SubReport1'
        ExpandAll = False
        NewPrintJob = False
        OutlineSettings.CreateNode = True
        TraverseAllData = False
        DataPipelineName = 'ppBDEPAnulados'
        mmHeight = 5027
        mmLeft = 0
        mmTop = 14023
        mmWidth = 203200
        BandType = 7
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        object ppChildReport1: TppChildReport
          DataPipeline = ppBDEPAnulados
          PrinterSetup.BinName = 'Default'
          PrinterSetup.DocumentName = 'Report'
          PrinterSetup.PaperName = 'Carta'
          PrinterSetup.PrinterName = 'Default'
          PrinterSetup.mmMarginBottom = 6350
          PrinterSetup.mmMarginLeft = 6350
          PrinterSetup.mmMarginRight = 6350
          PrinterSetup.mmMarginTop = 6350
          PrinterSetup.mmPaperHeight = 279401
          PrinterSetup.mmPaperWidth = 215900
          PrinterSetup.PaperSize = 1
          Version = '7.02'
          mmColumnWidth = 0
          DataPipelineName = 'ppBDEPAnulados'
          object ppTitleBand1: TppTitleBand
            mmBottomOffset = 0
            mmHeight = 13758
            mmPrintPosition = 0
            object ppLabel23: TppLabel
              UserName = 'Label23'
              Caption = 'Documentos anulados:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = [fsBold]
              Transparent = True
              mmHeight = 3704
              mmLeft = 1852
              mmTop = 529
              mmWidth = 38100
              BandType = 1
            end
            object ppShape1: TppShape
              UserName = 'Shape1'
              mmHeight = 8996
              mmLeft = 1852
              mmTop = 4763
              mmWidth = 23284
              BandType = 1
            end
            object ppLabel24: TppLabel
              UserName = 'Label24'
              Caption = 'C'#243'digo modular'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 7409
              mmLeft = 2646
              mmTop = 5556
              mmWidth = 21696
              BandType = 1
            end
            object ppShape2: TppShape
              UserName = 'Shape2'
              mmHeight = 8996
              mmLeft = 24871
              mmTop = 4763
              mmWidth = 55032
              BandType = 1
            end
            object ppLabel25: TppLabel
              UserName = 'Label25'
              Caption = 'Apellidos y nombre(s)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 7409
              mmLeft = 25665
              mmTop = 5556
              mmWidth = 32015
              BandType = 1
            end
            object ppShape3: TppShape
              UserName = 'Shape3'
              mmHeight = 8996
              mmLeft = 79640
              mmTop = 4763
              mmWidth = 18522
              BandType = 1
            end
            object ppLabel26: TppLabel
              UserName = 'Label26'
              Caption = 'D.N.I.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 7409
              mmLeft = 81756
              mmTop = 5556
              mmWidth = 11113
              BandType = 1
            end
            object ppShape4: TppShape
              UserName = 'Shape4'
              mmHeight = 8996
              mmLeft = 97896
              mmTop = 4763
              mmWidth = 20109
              BandType = 1
            end
            object ppLabel27: TppLabel
              UserName = 'Label27'
              Caption = 'Monto solicitado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 7409
              mmLeft = 98425
              mmTop = 5556
              mmWidth = 19050
              BandType = 1
            end
            object ppShape5: TppShape
              UserName = 'Shape5'
              mmHeight = 8996
              mmLeft = 117740
              mmTop = 4763
              mmWidth = 79903
              BandType = 1
            end
            object ppLabel28: TppLabel
              UserName = 'Label28'
              Caption = 'Motivo de anulaci'#243'n'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              WordWrap = True
              mmHeight = 7409
              mmLeft = 120650
              mmTop = 5556
              mmWidth = 17992
              BandType = 1
            end
          end
          object ppDetailBand2: TppDetailBand
            mmBottomOffset = 0
            mmHeight = 3969
            mmPrintPosition = 0
            object ppDBText11: TppDBText
              UserName = 'DBText11'
              DataField = 'ASOCODMOD'
              DataPipeline = ppBDEPAnulados
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppBDEPAnulados'
              mmHeight = 3704
              mmLeft = 2646
              mmTop = 0
              mmWidth = 21696
              BandType = 4
            end
            object ppDBText12: TppDBText
              UserName = 'DBText12'
              DataField = 'ASOAPENOM'
              DataPipeline = ppBDEPAnulados
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppBDEPAnulados'
              mmHeight = 3704
              mmLeft = 25665
              mmTop = 0
              mmWidth = 53446
              BandType = 4
            end
            object ppDBText13: TppDBText
              UserName = 'DBText13'
              DataField = 'ASODNI'
              DataPipeline = ppBDEPAnulados
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppBDEPAnulados'
              mmHeight = 3704
              mmLeft = 80433
              mmTop = 0
              mmWidth = 16933
              BandType = 4
            end
            object ppDBText14: TppDBText
              UserName = 'DBText14'
              DataField = 'MONTOSOL'
              DataPipeline = ppBDEPAnulados
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              TextAlignment = taRightJustified
              Transparent = True
              DataPipelineName = 'ppBDEPAnulados'
              mmHeight = 3704
              mmLeft = 98690
              mmTop = 0
              mmWidth = 18521
              BandType = 4
            end
            object ppDBText15: TppDBText
              UserName = 'DBText15'
              DataField = 'MOTANUL'
              DataPipeline = ppBDEPAnulados
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Name = 'Courier New'
              Font.Size = 8
              Font.Style = []
              Transparent = True
              DataPipelineName = 'ppBDEPAnulados'
              mmHeight = 3704
              mmLeft = 118534
              mmTop = 0
              mmWidth = 78317
              BandType = 4
            end
          end
        end
      end
    end
    object ppGroup1: TppGroup
      BreakName = 'CREDEV'
      DataPipeline = ppDBDesEfe
      OutlineSettings.CreateNode = True
      UserName = 'Group1'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBDesEfe'
      object ppGroupHeaderBand1: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 5556
        mmPrintPosition = 0
        object ppDBText9: TppDBText
          UserName = 'DBText9'
          DataField = 'CREDEV'
          DataPipeline = ppDBDesEfe
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 10
          Font.Style = [fsBold, fsUnderline]
          Transparent = True
          DataPipelineName = 'ppDBDesEfe'
          mmHeight = 4233
          mmLeft = 1058
          mmTop = 265
          mmWidth = 72231
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand1: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 16140
        mmPrintPosition = 0
        object ppDBCalc1: TppDBCalc
          UserName = 'DBCalc1'
          DataField = 'MONTOSOL'
          DataPipeline = ppDBDesEfe
          DisplayFormat = '###,###.#0'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          ParentDataPipeline = False
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppDBDesEfe'
          mmHeight = 4233
          mmLeft = 137054
          mmTop = 4233
          mmWidth = 24871
          BandType = 5
          GroupNo = 0
        end
        object ppLine1: TppLine
          UserName = 'Line1'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1588
          mmLeft = 0
          mmTop = 1323
          mmWidth = 199496
          BandType = 5
          GroupNo = 0
        end
        object ppLine2: TppLine
          UserName = 'Line2'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1588
          mmLeft = 0
          mmTop = 14552
          mmWidth = 199496
          BandType = 5
          GroupNo = 0
        end
        object ppLabel17: TppLabel
          UserName = 'Label12'
          AutoSize = False
          Caption = 'Total Desembolsado Por Dia   :   '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 85461
          mmTop = 4233
          mmWidth = 49213
          BandType = 5
          GroupNo = 0
        end
        object ppLabel18: TppLabel
          UserName = 'Label18'
          AutoSize = False
          Caption = 'Total Movimientos Por Dia         :   '
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 85196
          mmTop = 8996
          mmWidth = 49213
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc2: TppDBCalc
          UserName = 'DBCalc2'
          DataField = 'ASOCODMOD'
          DataPipeline = ppDBDesEfe
          DisplayFormat = '###,###'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          ParentDataPipeline = False
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DBCalcType = dcCount
          DataPipelineName = 'ppDBDesEfe'
          mmHeight = 4233
          mmLeft = 137054
          mmTop = 8996
          mmWidth = 24606
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppGroup2: TppGroup
      BreakName = 'FECPAGO'
      DataPipeline = ppDBDesEfe
      KeepTogether = True
      OutlineSettings.CreateNode = True
      UserName = 'Group2'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppDBDesEfe'
      object ppGroupHeaderBand2: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 19844
        mmPrintPosition = 0
        object ppDBText1: TppDBText
          UserName = 'DBText1'
          DataField = 'FECPAGO'
          DataPipeline = ppDBDesEfe
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 12cpi'
          Font.Size = 10
          Font.Style = [fsBold]
          ParentDataPipeline = False
          Transparent = True
          DataPipelineName = 'ppDBDesEfe'
          mmHeight = 5292
          mmLeft = 1852
          mmTop = 1058
          mmWidth = 20373
          BandType = 3
          GroupNo = 1
        end
        object ppLine11: TppLine
          UserName = 'Line101'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1588
          mmLeft = 0
          mmTop = 7673
          mmWidth = 201348
          BandType = 3
          GroupNo = 1
        end
        object ppLine12: TppLine
          UserName = 'Line12'
          Pen.Style = psDot
          Weight = 0.750000000000000000
          mmHeight = 1588
          mmLeft = 0
          mmTop = 19315
          mmWidth = 201348
          BandType = 3
          GroupNo = 1
        end
        object ppLabel1: TppLabel
          UserName = 'Label1'
          AutoSize = False
          Caption = 'Use'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 2646
          mmTop = 14552
          mmWidth = 6879
          BandType = 3
          GroupNo = 1
        end
        object ppLabel2: TppLabel
          UserName = 'Label2'
          AutoSize = False
          Caption = 'Modular'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 12435
          mmTop = 14552
          mmWidth = 12435
          BandType = 3
          GroupNo = 1
        end
        object ppLabel3: TppLabel
          UserName = 'Label3'
          AutoSize = False
          Caption = 'Codigo'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 12435
          mmTop = 10054
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel4: TppLabel
          UserName = 'Label4'
          AutoSize = False
          Caption = 'Apellidos y Nombres'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 33867
          mmTop = 14552
          mmWidth = 35719
          BandType = 3
          GroupNo = 1
        end
        object ppLabel5: TppLabel
          UserName = 'Label5'
          AutoSize = False
          Caption = 'D.N.I.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 96838
          mmTop = 14552
          mmWidth = 9790
          BandType = 3
          GroupNo = 1
        end
        object ppLabel6: TppLabel
          UserName = 'Label6'
          AutoSize = False
          Caption = 'Documento'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 116946
          mmTop = 14552
          mmWidth = 16933
          BandType = 3
          GroupNo = 1
        end
        object ppLabel7: TppLabel
          UserName = 'Label7'
          AutoSize = False
          Caption = 'Nro.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 116946
          mmTop = 10054
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel8: TppLabel
          UserName = 'Label8'
          AutoSize = False
          Caption = 'Monto'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 148432
          mmTop = 10054
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel14: TppLabel
          UserName = 'Label14'
          AutoSize = False
          Caption = 'Pagado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 148432
          mmTop = 14552
          mmWidth = 12435
          BandType = 3
          GroupNo = 1
        end
        object ppLabel15: TppLabel
          UserName = 'Label15'
          AutoSize = False
          Caption = 'Hora'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 164836
          mmTop = 10054
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel16: TppLabel
          UserName = 'Label16'
          AutoSize = False
          Caption = 'Transac.'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 164836
          mmTop = 14552
          mmWidth = 12435
          BandType = 3
          GroupNo = 1
        end
        object ppLabel21: TppLabel
          UserName = 'Label21'
          AutoSize = False
          Caption = 'Tipo'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 184415
          mmTop = 10319
          mmWidth = 12171
          BandType = 3
          GroupNo = 1
        end
        object ppLabel22: TppLabel
          UserName = 'Label22'
          AutoSize = False
          Caption = 'Asociado'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Name = 'Draft 20cpi'
          Font.Size = 9
          Font.Style = []
          Transparent = True
          mmHeight = 4233
          mmLeft = 184415
          mmTop = 14817
          mmWidth = 15610
          BandType = 3
          GroupNo = 1
        end
      end
      object ppGroupFooterBand2: TppGroupFooterBand
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
    end
  end
  object ppBDEPAnulados: TppBDEPipeline
    DataSource = DM1.dsReporte1
    UserName = 'BDEPAnulados'
    Left = 19
    Top = 189
  end
  object ppRepSDepCta: TppReport
    AutoStop = False
    DataPipeline = ppDBDesEfe
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'Carta'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 279401
    PrinterSetup.mmPaperWidth = 215900
    PrinterSetup.PaperSize = 1
    Template.FileName = 
      'C:\Documents and Settings\rmedina\Escritorio\Caja\SRC_201104_CAJ' +
      '\SRC_201104_CAJ\DesCta.rtm'
    DeviceType = 'Screen'
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 64
    Top = 192
    Version = '7.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBDesEfe'
    object ppHeaderBand2: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 37042
      mmPrintPosition = 0
      object ppLabel29: TppLabel
        UserName = 'Label29'
        Caption = 'DERRAMA MAGISTERIAL'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 3969
        mmTop = 0
        mmWidth = 34396
        BandType = 0
      end
      object ppLabel30: TppLabel
        UserName = 'Label105'
        Caption = 'Sistema De Creditos y Cobranzas'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 4498
        mmWidth = 43656
        BandType = 0
      end
      object ppLabel31: TppLabel
        UserName = 'Label31'
        Caption = 'Fecha   :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 0
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel32: TppLabel
        UserName = 'Label32'
        Caption = 'Hora     :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163513
        mmTop = 4498
        mmWidth = 11377
        BandType = 0
      end
      object ppLabel33: TppLabel
        UserName = 'Label33'
        Caption = 'Pag      :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 163777
        mmTop = 8996
        mmWidth = 11113
        BandType = 0
      end
      object ppSystemVariable4: TppSystemVariable
        UserName = 'SystemVariable4'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175684
        mmTop = 265
        mmWidth = 16140
        BandType = 0
      end
      object ppSystemVariable5: TppSystemVariable
        UserName = 'SystemVariable5'
        VarType = vtTime
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 175419
        mmTop = 5027
        mmWidth = 16404
        BandType = 0
      end
      object ppSystemVariable6: TppSystemVariable
        UserName = 'SystemVariable6'
        VarType = vtPageNo
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3969
        mmLeft = 175684
        mmTop = 9260
        mmWidth = 1323
        BandType = 0
      end
      object ppLabel34: TppLabel
        UserName = 'Label34'
        AutoSize = False
        Caption = 'DESEMBOLSO EN EFECTIVO  DEL 10/06/2003    AL   13/06/2003'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 12cpi'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 15875
        mmWidth = 183092
        BandType = 0
      end
      object ppLabel35: TppLabel
        UserName = 'Label35'
        AutoSize = False
        Caption = 'Desembolsado Por :'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Name = 'Draft 20cpi'
        Font.Size = 10
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 3704
        mmTop = 20902
        mmWidth = 183091
        BandType = 0
      end
      object ppShape6: TppShape
        UserName = 'Shape6'
        mmHeight = 9260
        mmLeft = 3704
        mmTop = 27517
        mmWidth = 15080
        BandType = 0
      end
      object ppLabel36: TppLabel
        UserName = 'Label36'
        Caption = 'Unidad Gesti'#243'n'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 7408
        mmLeft = 4498
        mmTop = 28310
        mmWidth = 13494
        BandType = 0
      end
      object ppShape7: TppShape
        UserName = 'Shape7'
        mmHeight = 9260
        mmLeft = 18521
        mmTop = 27517
        mmWidth = 24342
        BandType = 0
      end
      object ppLabel37: TppLabel
        UserName = 'Label37'
        Caption = 'C'#243'digo modular'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 7673
        mmLeft = 19050
        mmTop = 28046
        mmWidth = 17198
        BandType = 0
      end
      object ppShape8: TppShape
        UserName = 'Shape8'
        mmHeight = 9260
        mmLeft = 42598
        mmTop = 27517
        mmWidth = 76728
        BandType = 0
      end
      object ppLabel38: TppLabel
        UserName = 'Label38'
        Caption = 'Apellidos y Nombres'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 7673
        mmLeft = 43392
        mmTop = 28310
        mmWidth = 33602
        BandType = 0
      end
      object ppShape9: TppShape
        UserName = 'Shape9'
        mmHeight = 9260
        mmLeft = 119063
        mmTop = 27517
        mmWidth = 19845
        BandType = 0
      end
      object ppLabel39: TppLabel
        UserName = 'Label39'
        Caption = 'D.N.I.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 7673
        mmLeft = 119856
        mmTop = 28310
        mmWidth = 11642
        BandType = 0
      end
      object ppShape10: TppShape
        UserName = 'Shape10'
        mmHeight = 9260
        mmLeft = 138642
        mmTop = 27517
        mmWidth = 20902
        BandType = 0
      end
      object ppLabel40: TppLabel
        UserName = 'Label40'
        Caption = 'Importe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 3969
        mmLeft = 139436
        mmTop = 28310
        mmWidth = 16933
        BandType = 0
      end
      object ppShape11: TppShape
        UserName = 'Shape101'
        mmHeight = 9260
        mmLeft = 159279
        mmTop = 27517
        mmWidth = 24077
        BandType = 0
      end
      object ppLabel41: TppLabel
        UserName = 'Label401'
        Caption = 'N'#186'  Voucher'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        WordWrap = True
        mmHeight = 7673
        mmLeft = 160073
        mmTop = 28310
        mmWidth = 19579
        BandType = 0
      end
    end
    object ppDetailBand3: TppDetailBand
      mmBottomOffset = 0
      mmHeight = 3175
      mmPrintPosition = 0
      object ppDBText16: TppDBText
        UserName = 'DBText16'
        DataField = 'USEID'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 2910
        mmLeft = 4498
        mmTop = 0
        mmWidth = 13494
        BandType = 4
      end
      object ppDBText17: TppDBText
        UserName = 'DBText17'
        DataField = 'ASOCODMOD'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 2910
        mmLeft = 19050
        mmTop = 0
        mmWidth = 23283
        BandType = 4
      end
      object ppDBText18: TppDBText
        UserName = 'DBText18'
        DataField = 'ASOAPENOMDNI'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 2910
        mmLeft = 43127
        mmTop = 0
        mmWidth = 75671
        BandType = 4
      end
      object ppDBText19: TppDBText
        UserName = 'DBText19'
        AutoSize = True
        DataField = 'ASODNI'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 3006
        mmLeft = 119592
        mmTop = 0
        mmWidth = 13547
        BandType = 4
      end
      object ppDBText20: TppDBText
        UserName = 'DBText20'
        AutoSize = True
        DataField = 'MONTO'
        DataPipeline = ppDBDesEfe
        DisplayFormat = '###,###.#0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 2921
        mmLeft = 139162
        mmTop = 0
        mmWidth = 19854
        BandType = 4
      end
      object ppDBText21: TppDBText
        UserName = 'DBText21'
        AutoSize = True
        DataField = 'DOCDEPCTA'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 2921
        mmLeft = 159799
        mmTop = 0
        mmWidth = 23029
        BandType = 4
      end
      object ppDBText22: TppDBText
        UserName = 'DBText22'
        AutoSize = True
        DataField = 'FLGFSC'
        DataPipeline = ppDBDesEfe
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 3006
        mmLeft = 184150
        mmTop = 0
        mmWidth = 5821
        BandType = 4
      end
    end
    object ppSummaryBand2: TppSummaryBand
      mmBottomOffset = 0
      mmHeight = 5027
      mmPrintPosition = 0
      object ppLine7: TppLine
        UserName = 'Line7'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 3704
        mmTop = 0
        mmWidth = 183091
        BandType = 7
      end
      object ppLine8: TppLine
        UserName = 'Line8'
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 3704
        mmTop = 4763
        mmWidth = 183092
        BandType = 7
      end
      object ppLabel42: TppLabel
        UserName = 'Label42'
        Caption = 'Total S/.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3703
        mmLeft = 117475
        mmTop = 529
        mmWidth = 19050
        BandType = 7
      end
      object ppDBCalc5: TppDBCalc
        UserName = 'DBCalc5'
        DataField = 'MONTO'
        DataPipeline = ppDBDesEfe
        DisplayFormat = '###,###.#0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Courier New'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBDesEfe'
        mmHeight = 3703
        mmLeft = 139171
        mmTop = 529
        mmWidth = 19844
        BandType = 7
      end
    end
  end
end
