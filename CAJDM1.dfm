object DM1: TDM1
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 4
  Top = 4
  Height = 478
  Width = 638
  object cdsUsuarios: TwwClientDataSet
    Aggregates = <>
    IndexFieldNames = 'USERID'
    Params = <>
    ProviderName = 'dspUsuario'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 64
    Top = 9
  end
  object dsUsuarios: TwwDataSource
    DataSet = cdsUsuarios
    Left = 64
    Top = 22
  end
  object cdsGrupos: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspGrupos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 122
    Top = 9
  end
  object dsGrupos: TwwDataSource
    DataSet = cdsGrupos
    Left = 122
    Top = 22
  end
  object cdsMGrupo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMGrupo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 178
    Top = 9
  end
  object dsMGrupo: TwwDataSource
    DataSet = cdsMGrupo
    Left = 178
    Top = 22
  end
  object cdsAcceso: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAcceso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 229
    Top = 9
  end
  object dsAcceso: TwwDataSource
    DataSet = cdsAcceso
    Left = 229
    Top = 22
  end
  object cdsDLabo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDLabo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 335
    Top = 9
  end
  object dsDLabo: TwwDataSource
    DataSet = cdsDLabo
    Left = 334
    Top = 22
  end
  object cdsDFam: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDFam'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 388
    Top = 9
  end
  object dsDFam: TwwDataSource
    DataSet = cdsDFam
    Left = 391
    Top = 29
  end
  object cdsEjecuta: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvEjecuta'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ValidateWithMask = True
    Left = 19
    Top = 198
  end
  object dsEjecuta: TwwDataSource
    DataSet = cdsEjecuta
    Left = 19
    Top = 211
  end
  object cdsAso: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 50
    Params = <>
    ProviderName = 'prvAso'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    PictureMasks.Strings = (
      'ASORUC'#9'###########'#9'T'#9'F'
      'ASOID'#9'*15[#]'#9'T'#9'F'
      'ASONUMDIR'#9'*5[#]'#9'T'#9'F'
      'ASODPTO'#9'*5[#]'#9'T'#9'F'
      'ASORESNOM'#9'*15[#]'#9'T'#9'F')
    ValidateWithMask = True
    Left = 277
    Top = 9
  end
  object dsAso: TwwDataSource
    DataSet = cdsAso
    Left = 277
    Top = 22
  end
  object cdsCtasBco: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCtasBco'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 444
    Top = 9
  end
  object dsCtasBco: TwwDataSource
    DataSet = cdsCtasBco
    Left = 447
    Top = 22
  end
  object cdsResol: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvResol'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 498
    Top = 9
  end
  object dsResol: TwwDataSource
    DataSet = cdsResol
    Left = 498
    Top = 22
  end
  object cdsDSocioE: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDSocioE'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 557
    Top = 9
  end
  object dsDSocioE: TwwDataSource
    DataSet = cdsDSocioE
    Left = 558
    Top = 22
  end
  object cdsUSES: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUSES'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 16
    Top = 70
  end
  object dsUSES: TwwDataSource
    DataSet = cdsUSES
    Left = 16
    Top = 83
  end
  object cdsUPro: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUPro'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 62
    Top = 70
  end
  object dsUPro: TwwDataSource
    DataSet = cdsUPro
    Left = 63
    Top = 83
  end
  object cdsUPago: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUPago'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 115
    Top = 70
  end
  object dsUPago: TwwDataSource
    DataSet = cdsUPago
    Left = 115
    Top = 83
  end
  object cdsTResol: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTResol'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 290
    Top = 588
  end
  object dsTResol: TwwDataSource
    DataSet = cdsTResol
    Left = 291
    Top = 601
  end
  object cdsTPension: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTPension'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 248
    Top = 70
  end
  object dsTPension: TwwDataSource
    DataSet = cdsTPension
    Left = 249
    Top = 83
  end
  object cdsTAso: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 622
    Top = 133
  end
  object dsTAso: TwwDataSource
    DataSet = cdsTAso
    Left = 623
    Top = 146
  end
  object cdsSAso: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvSAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 354
    Top = 70
  end
  object dsSAso: TwwDataSource
    DataSet = cdsSAso
    Left = 355
    Top = 83
  end
  object cdsCEdu: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 50
    Params = <>
    ProviderName = 'prvCEdu'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 401
    Top = 70
  end
  object dsCEdu: TwwDataSource
    DataSet = cdsCEdu
    Left = 401
    Top = 83
  end
  object cdsCAso: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 543
    Top = 70
  end
  object dsCAso: TwwDataSource
    DataSet = cdsCAso
    Left = 543
    Top = 83
  end
  object cdsTUSE: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTUSE'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 590
    Top = 70
  end
  object dsTUSE: TwwDataSource
    DataSet = cdsTUSE
    Left = 590
    Top = 83
  end
  object cdsOfDes: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvOfDes'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 494
    Top = 70
  end
  object dsOfDes: TwwDataSource
    DataSet = cdsOfDes
    Left = 494
    Top = 83
  end
  object cdsCViv: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCViv'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 445
    Top = 70
  end
  object dsCViv: TwwDataSource
    DataSet = cdsCViv
    Left = 445
    Top = 83
  end
  object cdsQry: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 16
    Top = 133
  end
  object dsQry: TwwDataSource
    DataSet = cdsQry
    Left = 16
    Top = 146
  end
  object cdsDpto: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDpto'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 55
    Top = 133
  end
  object cdsTVia: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTVia'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 100
    Top = 133
    object cdsTViaTIPVIAID: TStringField
      DisplayLabel = 'ID'
      DisplayWidth = 2
      FieldName = 'TIPVIAID'
      Size = 2
    end
    object cdsTViaTIPVIADES: TStringField
      DisplayLabel = 'DESCRIPCION'
      DisplayWidth = 30
      FieldName = 'TIPVIADES'
      Size = 30
    end
  end
  object cdsDist: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDist'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 140
    Top = 133
  end
  object cdsTZona: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTZona'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 236
    Top = 133
  end
  object cdsTDoc: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTDoc'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 329
    Top = 133
  end
  object cdsUbigeo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUbigeo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 378
    Top = 133
  end
  object cdsProvin: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvProvin'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 430
    Top = 133
  end
  object cdsEstCiv: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvEstCiv'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 480
    Top = 133
  end
  object cdsBcos: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvBcos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 284
    Top = 133
  end
  object dsTDoc: TwwDataSource
    DataSet = cdsTDoc
    Left = 329
    Top = 146
  end
  object dsEstCiv: TwwDataSource
    DataSet = cdsEstCiv
    Left = 480
    Top = 146
  end
  object dsUbigeo: TwwDataSource
    DataSet = cdsUbigeo
    Left = 378
    Top = 146
  end
  object dsProvin: TwwDataSource
    DataSet = cdsProvin
    Left = 430
    Top = 146
  end
  object dsDpto: TwwDataSource
    DataSet = cdsDpto
    Left = 55
    Top = 146
  end
  object dsBcos: TwwDataSource
    DataSet = cdsBcos
    Left = 284
    Top = 146
  end
  object dsTVia: TwwDataSource
    DataSet = cdsTVia
    Left = 100
    Top = 146
  end
  object dsDist: TwwDataSource
    DataSet = cdsDist
    Left = 140
    Top = 146
  end
  object dsTZona: TwwDataSource
    DataSet = cdsTZona
    Left = 236
    Top = 146
  end
  object cdsPais: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvPais'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 64
    Top = 198
  end
  object dsPais: TwwDataSource
    DataSet = cdsPais
    Left = 64
    Top = 211
  end
  object cdsGradoI: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvGradoI'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 110
    Top = 198
  end
  object dsGradoI: TwwDataSource
    DataSet = cdsGradoI
    Left = 110
    Top = 211
  end
  object cdsGradoA: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvGradoA'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 163
    Top = 198
  end
  object dsGradoA: TwwDataSource
    DataSet = cdsGradoA
    Left = 163
    Top = 211
  end
  object cdsProf: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvProf'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 211
    Top = 198
  end
  object dsProf: TwwDataSource
    DataSet = cdsProf
    Left = 211
    Top = 211
  end
  object cdsTRela: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTRela'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 257
    Top = 198
  end
  object cdsCtasAso: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 50
    Params = <>
    ProviderName = 'prvCtasAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 367
    Top = 198
  end
  object dsCtasAso: TwwDataSource
    DataSet = cdsCtasAso
    Left = 367
    Top = 211
  end
  object cdsAportes: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 50
    Params = <>
    ProviderName = 'prvAportes'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 426
    Top = 198
  end
  object dsAportes: TwwDataSource
    DataSet = cdsAportes
    Left = 426
    Top = 211
  end
  object cdsSexo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 527
    Top = 133
  end
  object dsSexo: TwwDataSource
    DataSet = cdsSexo
    Left = 527
    Top = 146
  end
  object cdsLugNac: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUbigeo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 483
    Top = 198
  end
  object dsLugNac: TwwDataSource
    DataSet = cdsLugNac
    Left = 483
    Top = 211
  end
  object cdsTMoneda: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTMoneda'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 816
    Top = 198
  end
  object cdsRepresentante: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvRepresentante'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 146
    Top = 259
  end
  object cdsCuentas: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentas'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 19
    Top = 259
  end
  object dsCuentas: TwwDataSource
    DataSet = cdsCuentas
    Left = 19
    Top = 272
  end
  object dsTMoneda: TwwDataSource
    DataSet = cdsTMoneda
    Left = 817
    Top = 211
  end
  object dsRepresentante: TwwDataSource
    DataSet = cdsRepresentante
    Left = 146
    Top = 272
  end
  object cdsFPago: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvFPago'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 215
    Top = 259
  end
  object dsFPago: TwwDataSource
    DataSet = cdsFPago
    Left = 216
    Top = 272
  end
  object cdsDetRegCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDetRegCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 337
    Top = 259
  end
  object dsDetRegCob: TwwDataSource
    DataSet = cdsDetRegCob
    Left = 338
    Top = 272
  end
  object cdsRegCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvRegCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 269
    Top = 259
  end
  object cdsSitRepr: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvSitRepr'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 401
    Top = 259
  end
  object cdsFRepr: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvFRepr'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 453
    Top = 259
  end
  object dsSitRepr: TwwDataSource
    DataSet = cdsSitRepr
    Left = 401
    Top = 272
  end
  object dsFRepr: TwwDataSource
    DataSet = cdsFRepr
    Left = 455
    Top = 272
  end
  object cdsRepresentante1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvRepresentante'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 574
    Top = 259
  end
  object dsRepresentante1: TwwDataSource
    DataSet = cdsRepresentante1
    Left = 575
    Top = 272
  end
  object cdsSitCta: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvSitCta'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 502
    Top = 259
  end
  object dsSitCta: TwwDataSource
    DataSet = cdsSitCta
    Left = 503
    Top = 272
  end
  object cdsFormaPago: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvFormaPago'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 550
    Top = 198
  end
  object dsFormaPago: TwwDataSource
    DataSet = cdsFormaPago
    Left = 550
    Top = 211
  end
  object cdsModelo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspModelo'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ValidateWithMask = True
    Left = 19
    Top = 322
  end
  object cdsPlantilla: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPlantilla'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 73
    Top = 322
  end
  object cdsPlanDet: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPlanDet'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 129
    Top = 322
  end
  object dsModelo: TwwDataSource
    DataSet = cdsModelo
    Left = 19
    Top = 335
  end
  object dsPlantilla: TwwDataSource
    DataSet = cdsPlantilla
    Left = 73
    Top = 335
  end
  object dsPlandet: TwwDataSource
    DataSet = cdsPlanDet
    Left = 129
    Top = 335
  end
  object cdsDetalle: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAutdisk'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    PictureMasks.Strings = (
      'MONTOTOT'#9'###,###,##0.00'#9'T'#9'F')
    ValidateWithMask = True
    Left = 245
    Top = 322
  end
  object dsDetalle: TwwDataSource
    DataSet = cdsDetalle
    Left = 245
    Top = 335
  end
  object cdsCambios: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTGE'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 309
    Top = 322
  end
  object dsCambios: TwwDataSource
    DataSet = cdsCambios
    Left = 311
    Top = 335
  end
  object tbOrigen: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBajaAutDisk'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 718
    Top = 588
  end
  object ds1: TwwDataSource
    DataSet = tbOrigen
    Left = 480
    Top = 602
  end
  object cdsEstado: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 614
    Top = 9
  end
  object dsEstado: TwwDataSource
    DataSet = cdsEstado
    Left = 614
    Top = 22
  end
  object cdsConvenio: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvConvenio'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 646
    Top = 70
  end
  object dsConvenio: TwwDataSource
    DataSet = cdsConvenio
    Left = 646
    Top = 83
  end
  object cdsCuotas: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuotas'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 575
    Top = 133
  end
  object dsCuotas: TwwDataSource
    DataSet = cdsCuotas
    Left = 575
    Top = 146
  end
  object cdsDcuotas: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuotas'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 616
    Top = 198
  end
  object dsDcuotas: TwwDataSource
    DataSet = cdsDcuotas
    Left = 616
    Top = 211
  end
  object cdsCredito: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCreditos'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ValidateWithMask = True
    Left = 766
    Top = 70
  end
  object dsCredito: TwwDataSource
    DataSet = cdsCredito
    Left = 766
    Top = 83
  end
  object CdsCBcos: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCbcos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 675
    Top = 198
  end
  object dsCBcos: TwwDataSource
    DataSet = CdsCBcos
    Left = 675
    Top = 211
  end
  object cdsReclamo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 673
    Top = 9
  end
  object dsReclamo: TwwDataSource
    DataSet = cdsReclamo
    Left = 674
    Top = 22
  end
  object cdsReclamoDCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoDCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 442
    Top = 322
  end
  object dsReclamoDCob: TwwDataSource
    DataSet = cdsReclamoDCob
    Left = 442
    Top = 335
  end
  object cdsTransacciones: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTransaccionCre'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 531
    Top = 322
  end
  object dstransacciones: TwwDataSource
    DataSet = cdsTransacciones
    Left = 533
    Top = 335
  end
  object cdsAsociados1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 657
    Top = 259
  end
  object dsAsociados1: TwwDataSource
    DataSet = cdsAsociados1
    Left = 657
    Top = 272
  end
  object cdsReclamoMotiv: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclMotivo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 613
    Top = 322
  end
  object dsReclamoMotiv: TwwDataSource
    DataSet = cdsReclamoMotiv
    Left = 613
    Top = 335
  end
  object cdsTCredito: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTCredito'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 689
    Top = 322
  end
  object dsTcredito: TwwDataSource
    DataSet = cdsTCredito
    Left = 689
    Top = 335
  end
  object cdsReclamo1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 19
    Top = 387
  end
  object dsReclamo1: TwwDataSource
    DataSet = cdsReclamo1
    Left = 19
    Top = 400
  end
  object cdsAsoX: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAso'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 72
    Top = 387
  end
  object dsAsoX: TwwDataSource
    DataSet = cdsAsoX
    Left = 71
    Top = 400
  end
  object cdsAsociados: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAsociados'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 127
    Top = 387
  end
  object dsAsociados: TwwDataSource
    DataSet = cdsAsociados
    Left = 127
    Top = 400
  end
  object cdsDevolucionCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDevolucionCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 206
    Top = 387
  end
  object cdsTransDevol: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTransaccion'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 290
    Top = 387
  end
  object cdsAgenciaBco: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAgenciaBco'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 405
    Top = 387
  end
  object dsAgenciaBco: TwwDataSource
    DataSet = cdsAgenciaBco
    Left = 405
    Top = 400
  end
  object cdsTmone: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTMoneda'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 470
    Top = 387
  end
  object dsTmone: TwwDataSource
    DataSet = cdsTmone
    Left = 470
    Top = 400
  end
  object cdsTtransaccion: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTtransaccion'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 538
    Top = 387
  end
  object cdsReporte: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReporte'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 19
    Top = 456
  end
  object dsReporte: TwwDataSource
    DataSet = cdsReporte
    Left = 19
    Top = 469
  end
  object cdsATransp: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAtransp'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 79
    Top = 456
  end
  object cdsRecauda: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvRecauda'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 367
    Top = 322
  end
  object cdsLiquid: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvLiquid'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 775
    Top = 387
  end
  object cdsPersRep: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvPersRep'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 206
    Top = 456
  end
  object dsATransp: TwwDataSource
    DataSet = cdsATransp
    Left = 79
    Top = 469
  end
  object dsRecauda: TwwDataSource
    DataSet = cdsRecauda
    Left = 367
    Top = 335
  end
  object dsLiquid: TwwDataSource
    DataSet = cdsLiquid
    Left = 775
    Top = 400
  end
  object dsPersRep: TwwDataSource
    DataSet = cdsPersRep
    Left = 206
    Top = 469
  end
  object cdsDetRegGlob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDetRegGlob'
    RemoteServer = DCOM1
    PictureMasks.Strings = (
      'DOCMTO'#9'*12[#][.*2[#]]'#9'T'#9'F')
    ValidateWithMask = True
    Left = 618
    Top = 387
  end
  object dsDetRegGlob: TwwDataSource
    DataSet = cdsDetRegGlob
    Left = 618
    Top = 400
  end
  object cdsQry2: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 680
    Top = 387
  end
  object cdsCobxUse: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCobxUse'
    RemoteServer = DCOM1
    PictureMasks.Strings = (
      'RCOBAPOVAL'#9'*12[#][.*2[#]]'#9'T'#9'F')
    ValidateWithMask = True
    Left = 663
    Top = 520
  end
  object dsCobxUse: TwwDataSource
    AutoEdit = False
    DataSet = cdsCobxUse
    Left = 666
    Top = 534
  end
  object cdsReporte1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReporte1'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 414
    Top = 456
  end
  object dsReporte1: TwwDataSource
    DataSet = cdsReporte1
    Left = 415
    Top = 469
  end
  object cdsAutdisk: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAutdisk'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ControlType.Strings = (
      'FREGCOB;CheckBox;S;N')
    ValidateWithMask = True
    Left = 746
    Top = 322
  end
  object cdsTransferencia: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAportes'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 733
    Top = 259
  end
  object dsTransferencia: TwwDataSource
    AutoEdit = False
    DataSet = cdsTransferencia
    Left = 733
    Top = 272
  end
  object cdsCtaCtes: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCtaCtes'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 782
    Top = 520
  end
  object cdsPeriodo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvPeriodo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 310
    Top = 198
  end
  object dsPeriodo: TwwDataSource
    DataSet = cdsPeriodo
    Left = 311
    Top = 211
  end
  object cdsBancos: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBancos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 825
    Top = 387
  end
  object dsBancos: TwwDataSource
    DataSet = cdsBancos
    Left = 826
    Top = 400
  end
  object cdsTRecauda: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTRecauda'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 471
    Top = 521
  end
  object dsTRecauda: TwwDataSource
    DataSet = cdsPadre
    Left = 471
    Top = 534
  end
  object cdsCuentaEst: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 277
    Top = 649
  end
  object dsCuentaEst: TwwDataSource
    DataSet = cdsCuentaEst
    Left = 277
    Top = 670
  end
  object cdsPadre: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvPadre'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 828
    Top = 9
  end
  object dsPadre: TwwDataSource
    DataSet = cdsPadre
    Left = 828
    Top = 22
  end
  object cdsHijo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvHijo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 783
    Top = 9
  end
  object dsHijo: TwwDataSource
    DataSet = cdsHijo
    Left = 783
    Top = 22
  end
  object cdsNieto: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvNieto'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 816
    Top = 70
  end
  object dsNieto: TwwDataSource
    DataSet = cdsNieto
    Left = 816
    Top = 83
  end
  object cdsDevolucion: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDevolucion'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 811
    Top = 322
  end
  object cdsCia: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCia'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 530
    Top = 588
  end
  object cdsSQL: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 633
    Top = 588
  end
  object cdsRTransporte: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuotas'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 739
    Top = 198
  end
  object dsRTransporte: TwwDataSource
    DataSet = cdsRTransporte
    Left = 739
    Top = 211
  end
  object cdsTransporte: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoDCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 784
    Top = 456
  end
  object dsTransporte: TwwDataSource
    DataSet = cdsTransporte
    Left = 784
    Top = 469
  end
  object cdsRRepresentante: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 790
    Top = 588
  end
  object dsRRepresentante: TwwDataSource
    DataSet = cdsRRepresentante
    Left = 790
    Top = 601
  end
  object wwDataSource1: TwwDataSource
    DataSet = cdsSQL
    Left = 530
    Top = 601
  end
  object cdsCCosto: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvTransaccionCre'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 546
    Top = 456
  end
  object dsCCosto: TwwDataSource
    DataSet = cdsCCosto
    Left = 546
    Top = 469
  end
  object cdsBoletaDCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDetRegGlob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 195
    Top = 322
  end
  object dsBoletaDCob: TwwDataSource
    DataSet = cdsBoletaDCob
    Left = 195
    Top = 335
  end
  object cdsBoletaCob: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuotas'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 402
    Top = 521
  end
  object dsBoletaCob: TwwDataSource
    DataSet = cdsBoletaCob
    Left = 402
    Top = 534
  end
  object cdsconcepto: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 92
    Top = 588
  end
  object dsconcepto: TwwDataSource
    DataSet = cdsconcepto
    Left = 89
    Top = 601
  end
  object cdsTipBoleta: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAbonoCreditos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 677
    Top = 133
  end
  object dsTipBoleta: TwwDataSource
    DataSet = cdsTipBoleta
    Left = 677
    Top = 146
  end
  object cdsReprCtaCte: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReclamoDCre'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 482
    Top = 456
  end
  object dsReprCtaCte: TwwDataSource
    DataSet = cdsReprCtaCte
    Left = 482
    Top = 469
  end
  object cdssitreclamo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvSitReclamo'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 156
    Top = 588
  end
  object dssitreclamo: TwwDataSource
    DataSet = cdssitreclamo
    Left = 157
    Top = 601
  end
  object cdsQry3: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvReporte'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 727
    Top = 9
  end
  object cdsQry4: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 839
    Top = 456
  end
  object dsQry3: TwwDataSource
    DataSet = cdsQry3
    Left = 727
    Top = 22
  end
  object dsQry4: TwwDataSource
    DataSet = cdsQry4
    Left = 839
    Top = 469
  end
  object cdsQry1: TwwClientDataSet
    Aggregates = <>
    AutoCalcFields = False
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 529
    Top = 521
  end
  object cdsSolicitudes: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 229
    Top = 588
  end
  object dsSolicitudes: TwwDataSource
    DataSet = cdsSolicitudes
    Left = 231
    Top = 601
  end
  object cdsListaCred: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 71
    Top = 259
  end
  object dsListaCred: TwwDataSource
    DataSet = cdsListaCred
    Left = 71
    Top = 272
  end
  object cdsSolicitudA: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 354
    Top = 588
  end
  object cdsSolicitud: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ValidateWithMask = True
    Left = 739
    Top = 133
  end
  object cdsConcre: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 727
    Top = 520
  end
  object dsConcre: TwwDataSource
    DataSet = cdsConcre
    Left = 728
    Top = 534
  end
  object cdsListaCreA: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 806
    Top = 259
  end
  object dsListaCreA: TwwDataSource
    DataSet = cdsListaCreA
    Left = 806
    Top = 272
  end
  object cdsTipCreA: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 797
    Top = 133
  end
  object dsTipCreA: TwwDataSource
    DataSet = cdsTipCreA
    Left = 798
    Top = 146
  end
  object cdsRelCapCuo: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 180
    Top = 70
  end
  object dsRelCapCuo: TwwDataSource
    DataSet = cdsRelCapCuo
    Left = 179
    Top = 83
  end
  object cdsCompromiso: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 83
    Top = 521
  end
  object dsCompromiso: TwwDataSource
    DataSet = cdsCompromiso
    Left = 83
    Top = 534
  end
  object cdsConsulta: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 710
    Top = 70
  end
  object dsConsulta: TwwDataSource
    DataSet = cdsConsulta
    Left = 710
    Top = 83
  end
  object cdsParam: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 301
    Top = 70
  end
  object dsParam: TwwDataSource
    DataSet = cdsParam
    Left = 301
    Top = 83
  end
  object cdsCob336: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 656
    Top = 456
  end
  object dsCob336: TwwDataSource
    DataSet = cdsCob336
    Left = 657
    Top = 469
  end
  object cdsSobrino: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvSobrino'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 183
    Top = 133
  end
  object dsSobrino: TwwDataSource
    DataSet = cdsSobrino
    Left = 183
    Top = 146
  end
  object cdsQry5: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTem7'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 345
    Top = 387
  end
  object dsqry5: TwwDataSource
    DataSet = cdsQry5
    Left = 345
    Top = 400
  end
  object cdsResultSet: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ValidateWithMask = True
    Left = 477
    Top = 588
  end
  object cdsMovCre: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCreditoCab'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 599
    Top = 456
  end
  object dsMovCre: TwwDataSource
    DataSet = cdsMovCre
    Left = 599
    Top = 469
  end
  object cdsAbonoCuotas: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvAbonoCuotas'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ValidateWithMask = True
    Left = 591
    Top = 521
  end
  object dsAbonoCuotas: TwwDataSource
    DataSet = cdsAbonoCuotas
    Left = 591
    Top = 534
  end
  object cdsUser: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvUser'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 724
    Top = 387
  end
  object cdsBancoEgr: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 25
    Top = 588
  end
  object cdsCCBco: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 19
    Top = 521
  end
  object dsCCBco: TwwDataSource
    DataSet = cdsCCBco
    Left = 19
    Top = 534
  end
  object cdsFormPago: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 142
    Top = 456
  end
  object dsFormPago: TwwDataSource
    DataSet = cdsFormPago
    Left = 145
    Top = 469
  end
  object cdsRec: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 256
    Top = 456
  end
  object dsRec: TwwDataSource
    DataSet = cdsRec
    Left = 256
    Top = 469
  end
  object cdsClaseAux: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 581
    Top = 588
  end
  object cdsAux: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 25
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 677
    Top = 588
  end
  object cdsTMon: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 300
    Top = 456
  end
  object dsTMon: TwwDataSource
    DataSet = cdsTMon
    Left = 301
    Top = 469
  end
  object cdsProvCta: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 353
    Top = 456
  end
  object dsProvCta: TwwDataSource
    DataSet = cdsProvCta
    Left = 354
    Top = 469
  end
  object cdsEquiv: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 224
    Top = 521
  end
  object dsEquiv: TwwDataSource
    DataSet = cdsEquiv
    Left = 226
    Top = 534
  end
  object cdsCnpEgr: TwwClientDataSet
    Aggregates = <>
    IndexFieldNames = 'CPTOID'
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 277
    Top = 521
  end
  object dsCnpEgr: TwwDataSource
    DataSet = cdsCnpEgr
    Left = 279
    Top = 534
  end
  object cdsFEfec: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 420
    Top = 588
  end
  object cdsMovRec: TwwClientDataSet
    Aggregates = <>
    PacketRecords = 10
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 333
    Top = 521
  end
  object dsMovRec: TwwDataSource
    DataSet = cdsMovRec
    Left = 335
    Top = 534
  end
  object cdsDocPago: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    OnReconcileError = cdsEjecutaReconcileError
    ControlType.Strings = (
      'TMONID;CustomEdit;dblcMoneda'
      'DETCPAG;CustomEdit;dbeTC'
      'DEMTOLOC;CustomEdit;dbeMPL'
      'DEMTOEXT;CustomEdit;dbeMPE')
    ValidateWithMask = True
    Left = 717
    Top = 456
  end
  object dsDocPago: TwwDataSource
    DataSet = cdsDocPago
    Left = 718
    Top = 469
  end
  object cdsDetRegCob1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvDetRegCob'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 163
    Top = 521
  end
  object dsDetRegCob1: TwwDataSource
    DataSet = cdsDetRegCob1
    Left = 163
    Top = 534
  end
  object dsQry1: TwwDataSource
    DataSet = cdsQry1
    Left = 529
    Top = 534
  end
  object dsTtransaccion: TwwDataSource
    DataSet = cdsTtransaccion
    Left = 538
    Top = 400
  end
  object dsDevolucionCob: TwwDataSource
    DataSet = cdsDevolucionCob
    Left = 206
    Top = 400
  end
  object dsTransDevol: TwwDataSource
    DataSet = cdsTransDevol
    Left = 290
    Top = 400
  end
  object dsQry2: TwwDataSource
    AutoEdit = False
    DataSet = cdsQry2
    Left = 680
    Top = 400
  end
  object dsUser: TwwDataSource
    DataSet = cdsUser
    Left = 724
    Top = 400
  end
  object dsSolicitud: TwwDataSource
    DataSet = cdsSolicitud
    Left = 740
    Top = 146
  end
  object dsTRela: TwwDataSource
    DataSet = cdsTRela
    Left = 257
    Top = 211
  end
  object dsRegCob: TwwDataSource
    DataSet = cdsRegCob
    Left = 270
    Top = 272
  end
  object dsAutdisk: TwwDataSource
    DataSet = cdsAutdisk
    Left = 746
    Top = 335
  end
  object dsDevolucion: TwwDataSource
    DataSet = cdsDevolucion
    Left = 812
    Top = 335
  end
  object dsCtaCtes: TwwDataSource
    DataSet = cdsCtaCtes
    Left = 783
    Top = 534
  end
  object dsSolicitudA: TwwDataSource
    DataSet = cdsSolicitudA
    Left = 355
    Top = 601
  end
  object MainMenu1: TMainMenu
    Left = 95
    Top = 648
  end
  object ExcelApp: TExcelApplication
    AutoConnect = False
    ConnectKind = ckNewInstance
    AutoQuit = False
    Left = 902
    Top = 517
  end
  object ExcelBook: TExcelWorkbook
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    Left = 906
    Top = 565
  end
  object WS: TExcelWorksheet
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    Left = 905
    Top = 609
  end
  object cdsQry6: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 848
    Top = 133
  end
  object dsQry6: TwwDataSource
    DataSet = cdsQry6
    Left = 848
    Top = 146
  end
  object cdsMovCnt1: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCreditos'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 871
    Top = 322
  end
  object dsMovCnt1: TwwDataSource
    DataSet = cdsMovCnt1
    Left = 871
    Top = 335
  end
  object cdsTipDesem: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspQry'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 871
    Top = 261
  end
  object dsTipdesem: TwwDataSource
    DataSet = cdsTipDesem
    Left = 871
    Top = 274
  end
  object dsCronograma: TDataSource
    DataSet = cdsCronograma
    Left = 884
    Top = 408
  end
  object cdsCronograma: TwwClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'CRECUOTA'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'CREFVEN'
        DataType = ftDate
      end
      item
        Name = 'CREAMORT'
        DataType = ftFloat
      end
      item
        Name = 'CREINTERES'
        DataType = ftFloat
      end
      item
        Name = 'CREFLAT'
        DataType = ftFloat
      end
      item
        Name = 'CREMTO'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    RemoteServer = DCOM1
    StoreDefs = True
    PictureMasks.Strings = (
      
        'TRES'#9'{{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]' +
        ',({{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]),[-' +
        ']{{#[#][#]{{;,###*[;,###]},*#}[.*#]},.#*#}[E[[+,-]#[#][#]]]}'#9'T'#9'F')
    ValidateWithMask = True
    Left = 884
    Top = 392
  end
  object IdFTP1: TIdFTP
    MaxLineAction = maException
    ReadTimeout = 0
    Host = '10.10.10.41'
    ProxySettings.ProxyType = fpcmNone
    ProxySettings.Port = 0
    Left = 890
    Top = 455
  end
  object tHoraSys: TTimer
    Enabled = False
    Left = 842
    Top = 520
  end
  object DCOM1: TSocketConnection
    ServerGUID = '{4B384EC2-0927-4315-B46F-1077998BBFF8}'
    ServerName = 'SrvAplCaj.srvDMCaj'
    Left = 12
    Top = 11
  end
  object cdsPag01a: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 85
    Top = 741
  end
  object dsPag01a: TwwDataSource
    DataSet = cdsPag01a
    Left = 85
    Top = 790
  end
  object cdsPag01b: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 173
    Top = 741
  end
  object dsPag01b: TwwDataSource
    DataSet = cdsPag01b
    Left = 173
    Top = 790
  end
  object cdsPag02a: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 261
    Top = 741
  end
  object dsPag02a: TwwDataSource
    DataSet = cdsPag02a
    Left = 261
    Top = 790
  end
  object cdsPag02b: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 349
    Top = 741
  end
  object dsPag02b: TwwDataSource
    DataSet = cdsPag02b
    Left = 349
    Top = 790
  end
  object cdsPag02c: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 437
    Top = 749
  end
  object dsPag02c: TwwDataSource
    DataSet = cdsPag02c
    Left = 437
    Top = 798
  end
  object cdsPag03a: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 533
    Top = 749
  end
  object dsPag03a: TwwDataSource
    DataSet = cdsPag03a
    Left = 533
    Top = 798
  end
  object cdsReporteDet01: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 980
    Top = 239
  end
  object dsReporteDet01: TwwDataSource
    DataSet = cdsReporteDet01
    Left = 981
    Top = 279
  end
  object cdsReporteDet02: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 980
    Top = 319
  end
  object dsReporteDet02: TwwDataSource
    DataSet = cdsReporteDet02
    Left = 981
    Top = 359
  end
  object cdsReporteRem: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 980
    Top = 415
  end
  object dsReporteRem: TwwDataSource
    DataSet = cdsReporteRem
    Left = 981
    Top = 455
  end
  object cdsRound: TwwClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'prvCuentaEst'
    RemoteServer = DCOM1
    ValidateWithMask = True
    Left = 988
    Top = 503
  end
  object dsRound: TwwDataSource
    DataSet = cdsRound
    Left = 989
    Top = 543
  end
end
