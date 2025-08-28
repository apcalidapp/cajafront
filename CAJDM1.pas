////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJDM1.pas
// Formulario              : DM1
// Fecha de Creación       :
// Autor                   : EQUIPO DE SISTEMAS
// Objetivo                : Modulo de Datos
//
// Actualizaciones
//                         : HPP_200904_CAJ - Realizado por EALVA
//                         : HPP_200908_CAJ - POR JDCRUZ -  MEMO 032-2009-DM-CB - SAR-2009-0660 - DAD-JD-2009-0137 - CUANDO SE MARCABA ALGUNA DE LAS CUOTAS POR PAGAR CON EL BOTON TfCronoPag.BitMarcarClick Y LUEGO SE DABA CLIC EN EL BOTON - TfCronoPag.BitPagar, CALCULABA EL MONTO A PAGAR SIN CONCIDERAR LOS INTERESES
//                         : HPP_200909_CAJ - por JDCRUZ  Memorándum 042-2009-DM-CB - SAR2009-0793 - DAD-JD-2009-0153 - Reporte Excel de operaciones efectivo por dia y Origen
//                         : HPP_201003_CAJ - por JCARBONEL - Informe 063-2009-DM-EPS - SAR-2009-0890 - DAD-JD-2009-0173 - VALIDAR FALLECIDOS
//                         : HPP_201101_CAJ - por EALVA - Memorándum 052-2010-DM-CB - SAR2010-0452 - Control de impresión
//                         : HPP_201103_CAJ - por RMZ - SE ADICIONA CONDICION PARA LA NUEVA OPCION DE DEVOLUCIONES AL FSC - SE ADICIONA EL FORMULARIO CAJF001
//                         : HPP_201107_CAJ - por RMZ - se incluye los ingresos por Devoluciones al FSC
//                         : HPP_201108_CAJ - por RMZ - ADICIONA EN EL SELEC LA TABLA DE DEVOLUCIONES DE EXCESOS AL FSC
//                         : HPC_201203_CAJ - por RMZ - se retira acceso a FTP para Fotos y Firma.
// DPP_201203_CAJ          : Pase se realiza de acuerdo al HPC_201203
//                         : HPC_201202_CAJ - por RMZ - se adiciona una variable publica para manejar un formaulario para varios tipos de cobranzas B=Banco P=Inconsistencia de Planilla, E=Efectivo
// DPP_201204_CAJ          : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201208_CAJ          : Se actualiza Fondo de Desgravamen en la cobranza
// DPP_201208_CAJ          : Pase a producción a partir del pase HPC_201208_CAJ
// SPP_201401_CAJ          : Cambio a DBExpress y Socket y Implementación de controles de caja
// SPP_201403_CAJ          : Cambios de acuerdo a los documentos HPC_201404 y HPC_201405.
// HPC_201406_CAJ          : No permitir aperturar caja, si existen dias anteriores sin cerrar
// SPP_201404_CAJ          : Se realiza el pase a producción a partir del pase HPC_201406_CAJ
// HPC_201901_CAJ          : Recibo de Ingresos en formato Laser
// HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
// HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
// CAJ_202201_HPC          : Mejoras en el modulo de Caja  

unit CAJDM1;


interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, MConnect, Wwdatsrc, wwclient, Provider,comctrls,  SIPSvcUTIL,uLkJSON,IdHTTP,
  StdCtrls, wwdblook, ExtCtrls, Mask, wwdbedit, IniFiles, Buttons, Wwdbdlg,
  wwdbdatetimepicker, DBCtrls, wwSpeedButton, wwDBNavigator, Grids,
  // Inicio: SPP_201403_CAJ
  Wwdbigrd, Wwdbgrid, dbiProcs, Wwdotdot, Wwdbcomb,
  variants, RecError, Menus, Math, Excel2000, OleServer, DBGrids,
  // Fin: SPP_201403_CAJ
  ExcelXP, Jpeg, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdFTP,
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
  shellapi, wwexport, SConnect, Sockets,
  DBTables, Wwquery,
  Dbierrs, Dbitypes, Wwtable,
  wwFrame,
  Wwdbspin,
// Inicio: SPP_201403_CAJ 
  winsock;				
// Fin: SPP_201403_CAJ
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket


type
  TDM1 = class(TDataModule)
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
    //DCOM1: TDCOMConnection;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket
    cdsUsuarios: TwwClientDataSet;
    dsUsuarios: TwwDataSource;
    cdsGrupos: TwwClientDataSet;
    dsGrupos: TwwDataSource;
    cdsMGrupo: TwwClientDataSet;
    dsMGrupo: TwwDataSource;
    cdsAcceso: TwwClientDataSet;
    dsAcceso: TwwDataSource;
    cdsDLabo: TwwClientDataSet;
    dsDLabo: TwwDataSource;
    cdsDFam: TwwClientDataSet;
    dsDFam: TwwDataSource;
    cdsEjecuta: TwwClientDataSet;
    dsEjecuta: TwwDataSource;
    cdsAso: TwwClientDataSet;
    dsAso: TwwDataSource;
    cdsCtasBco: TwwClientDataSet;
    dsCtasBco: TwwDataSource;
    cdsResol: TwwClientDataSet;
    dsResol: TwwDataSource;
    cdsDSocioE: TwwClientDataSet;
    dsDSocioE: TwwDataSource;
    cdsUSES: TwwClientDataSet;
    dsUSES: TwwDataSource;
    cdsUPro: TwwClientDataSet;
    dsUPro: TwwDataSource;
    cdsUPago: TwwClientDataSet;
    dsUPago: TwwDataSource;
    cdsTResol: TwwClientDataSet;
    dsTResol: TwwDataSource;
    cdsTPension: TwwClientDataSet;
    dsTPension: TwwDataSource;
    cdsTAso: TwwClientDataSet;
    dsTAso: TwwDataSource;
    cdsSAso: TwwClientDataSet;
    dsSAso: TwwDataSource;
    cdsCEdu: TwwClientDataSet;
    dsCEdu: TwwDataSource;
    cdsCAso: TwwClientDataSet;
    dsCAso: TwwDataSource;
    cdsTUSE: TwwClientDataSet;
    dsTUSE: TwwDataSource;
    cdsOfDes: TwwClientDataSet;
    dsOfDes: TwwDataSource;
    cdsCViv: TwwClientDataSet;
    dsCViv: TwwDataSource;
    cdsQry: TwwClientDataSet;
    dsQry: TwwDataSource;
    cdsDpto: TwwClientDataSet;
    cdsTVia: TwwClientDataSet;
    cdsDist: TwwClientDataSet;
    cdsTZona: TwwClientDataSet;
    cdsTDoc: TwwClientDataSet;
    cdsUbigeo: TwwClientDataSet;
    cdsProvin: TwwClientDataSet;
    cdsEstCiv: TwwClientDataSet;
    cdsBcos: TwwClientDataSet;
    dsTDoc: TwwDataSource;
    dsEstCiv: TwwDataSource;
    dsUbigeo: TwwDataSource;
    dsProvin: TwwDataSource;
    dsDpto: TwwDataSource;
    dsBcos: TwwDataSource;
    dsTVia: TwwDataSource;
    dsDist: TwwDataSource;
    dsTZona: TwwDataSource;
    cdsPais: TwwClientDataSet;
    dsPais: TwwDataSource;
    cdsGradoI: TwwClientDataSet;
    dsGradoI: TwwDataSource;
    cdsGradoA: TwwClientDataSet;
    dsGradoA: TwwDataSource;
    cdsProf: TwwClientDataSet;
    dsProf: TwwDataSource;
    cdsTRela: TwwClientDataSet;
    cdsCtasAso: TwwClientDataSet;
    dsCtasAso: TwwDataSource;
    cdsAportes: TwwClientDataSet;
    dsAportes: TwwDataSource;
    cdsSexo: TwwClientDataSet;
    dsSexo: TwwDataSource;
    cdsLugNac: TwwClientDataSet;
    dsLugNac: TwwDataSource;
    cdsTViaTIPVIADES: TStringField;
    cdsTViaTIPVIAID: TStringField;
    cdsTMoneda: TwwClientDataSet;
    cdsRepresentante: TwwClientDataSet;
    cdsCuentas: TwwClientDataSet;
    dsCuentas: TwwDataSource;
    dsTMoneda: TwwDataSource;
    dsRepresentante: TwwDataSource;
    cdsFPago: TwwClientDataSet;
    dsFPago: TwwDataSource;
    cdsDetRegCob: TwwClientDataSet;
    dsDetRegCob: TwwDataSource;
    cdsRegCob: TwwClientDataSet;
    cdsSitRepr: TwwClientDataSet;
    cdsFRepr: TwwClientDataSet;
    dsSitRepr: TwwDataSource;
    dsFRepr: TwwDataSource;
    cdsRepresentante1: TwwClientDataSet;
    dsRepresentante1: TwwDataSource;
    cdsSitCta: TwwClientDataSet;
    dsSitCta: TwwDataSource;
    cdsFormaPago: TwwClientDataSet;
    dsFormaPago: TwwDataSource;
    cdsModelo: TwwClientDataSet;
    cdsPlantilla: TwwClientDataSet;
    cdsPlanDet: TwwClientDataSet;
    dsModelo: TwwDataSource;
    dsPlantilla: TwwDataSource;
    dsPlandet: TwwDataSource;
    cdsDetalle: TwwClientDataSet;
    dsDetalle: TwwDataSource;
    cdsCambios: TwwClientDataSet;
    dsCambios: TwwDataSource;
    tbOrigen: TwwClientDataSet;
    ds1: TwwDataSource;
    cdsEstado: TwwClientDataSet;
    dsEstado: TwwDataSource;
    cdsConvenio: TwwClientDataSet;
    dsConvenio: TwwDataSource;
    cdsCuotas: TwwClientDataSet;
    dsCuotas: TwwDataSource;
    cdsDcuotas: TwwClientDataSet;
    dsDcuotas: TwwDataSource;
    cdsCredito: TwwClientDataSet;
    dsCredito: TwwDataSource;
    CdsCBcos: TwwClientDataSet;
    dsCBcos: TwwDataSource;
    cdsReclamo: TwwClientDataSet;
    dsReclamo: TwwDataSource;
    cdsReclamoDCob: TwwClientDataSet;
    dsReclamoDCob: TwwDataSource;
    cdsTransacciones: TwwClientDataSet;
    dstransacciones: TwwDataSource;
    cdsAsociados1: TwwClientDataSet;
    dsAsociados1: TwwDataSource;
    cdsReclamoMotiv: TwwClientDataSet;
    dsReclamoMotiv: TwwDataSource;
    cdsTCredito: TwwClientDataSet;
    dsTcredito: TwwDataSource;
    cdsReclamo1: TwwClientDataSet;
    dsReclamo1: TwwDataSource;
    cdsAsoX: TwwClientDataSet;
    dsAsoX: TwwDataSource;
    cdsAsociados: TwwClientDataSet;
    dsAsociados: TwwDataSource;
    cdsDevolucionCob: TwwClientDataSet;
    cdsTransDevol: TwwClientDataSet;
    cdsAgenciaBco: TwwClientDataSet;
    dsAgenciaBco: TwwDataSource;
    cdsTmone: TwwClientDataSet;
    dsTmone: TwwDataSource;
    cdsTtransaccion: TwwClientDataSet;
    cdsReporte: TwwClientDataSet;
    dsReporte: TwwDataSource;
    cdsATransp: TwwClientDataSet;
    cdsRecauda: TwwClientDataSet;
    cdsLiquid: TwwClientDataSet;
    cdsPersRep: TwwClientDataSet;
    dsATransp: TwwDataSource;
    dsRecauda: TwwDataSource;
    dsLiquid: TwwDataSource;
    dsPersRep: TwwDataSource;
    cdsDetRegGlob: TwwClientDataSet;
    dsDetRegGlob: TwwDataSource;
    cdsQry2: TwwClientDataSet;
    cdsCobxUse: TwwClientDataSet;
    dsCobxUse: TwwDataSource;
    cdsReporte1: TwwClientDataSet;
    dsReporte1: TwwDataSource;
    cdsAutdisk: TwwClientDataSet;
    cdsTransferencia: TwwClientDataSet;
    dsTransferencia: TwwDataSource;
    cdsCtaCtes: TwwClientDataSet;
    cdsPeriodo: TwwClientDataSet;
    dsPeriodo: TwwDataSource;
    cdsBancos: TwwClientDataSet;
    dsBancos: TwwDataSource;
    cdsTRecauda: TwwClientDataSet;
    dsTRecauda: TwwDataSource;
    cdsCuentaEst: TwwClientDataSet;
    dsCuentaEst: TwwDataSource;
    cdsPadre: TwwClientDataSet;
    dsPadre: TwwDataSource;
    cdsHijo: TwwClientDataSet;
    dsHijo: TwwDataSource;
    cdsNieto: TwwClientDataSet;
    dsNieto: TwwDataSource;
    cdsDevolucion: TwwClientDataSet;
    cdsCia: TwwClientDataSet;
    cdsSQL: TwwClientDataSet;
    cdsRTransporte: TwwClientDataSet;
    dsRTransporte: TwwDataSource;
    cdsTransporte: TwwClientDataSet;
    dsTransporte: TwwDataSource;
    cdsRRepresentante: TwwClientDataSet;
    dsRRepresentante: TwwDataSource;
    wwDataSource1: TwwDataSource;
    cdsCCosto: TwwClientDataSet;
    dsCCosto: TwwDataSource;
    cdsBoletaDCob: TwwClientDataSet;
    dsBoletaDCob: TwwDataSource;
    cdsBoletaCob: TwwClientDataSet;
    dsBoletaCob: TwwDataSource;
    cdsconcepto: TwwClientDataSet;
    dsconcepto: TwwDataSource;
    cdsTipBoleta: TwwClientDataSet;
    dsTipBoleta: TwwDataSource;
    cdsReprCtaCte: TwwClientDataSet;
    dsReprCtaCte: TwwDataSource;
    cdssitreclamo: TwwClientDataSet;
    dssitreclamo: TwwDataSource;
    cdsQry3: TwwClientDataSet;
    cdsQry4: TwwClientDataSet;
    dsQry3: TwwDataSource;
    dsQry4: TwwDataSource;
    cdsQry1: TwwClientDataSet;
    cdsSolicitudes: TwwClientDataSet;
    dsSolicitudes: TwwDataSource;
    cdsListaCred: TwwClientDataSet;
    dsListaCred: TwwDataSource;
    cdsSolicitudA: TwwClientDataSet;
    cdsSolicitud: TwwClientDataSet;
    cdsConcre: TwwClientDataSet;
    dsConcre: TwwDataSource;
    cdsListaCreA: TwwClientDataSet;
    dsListaCreA: TwwDataSource;
    cdsTipCreA: TwwClientDataSet;
    dsTipCreA: TwwDataSource;
    cdsRelCapCuo: TwwClientDataSet;
    dsRelCapCuo: TwwDataSource;
    cdsCompromiso: TwwClientDataSet;
    dsCompromiso: TwwDataSource;
    cdsConsulta: TwwClientDataSet;
    dsConsulta: TwwDataSource;
    cdsParam: TwwClientDataSet;
    dsParam: TwwDataSource;
    cdsCob336: TwwClientDataSet;
    dsCob336: TwwDataSource;
    cdsSobrino: TwwClientDataSet;
    dsSobrino: TwwDataSource;
    cdsQry5: TwwClientDataSet;
    dsqry5: TwwDataSource;
    cdsResultSet: TwwClientDataSet;
    cdsMovCre: TwwClientDataSet;
    dsMovCre: TwwDataSource;
    cdsAbonoCuotas: TwwClientDataSet;
    dsAbonoCuotas: TwwDataSource;
    cdsUser: TwwClientDataSet;
    cdsBancoEgr: TwwClientDataSet;
    cdsCCBco: TwwClientDataSet;
    dsCCBco: TwwDataSource;
    cdsFormPago: TwwClientDataSet;
    dsFormPago: TwwDataSource;
    cdsRec: TwwClientDataSet;
    dsRec: TwwDataSource;
    cdsClaseAux: TwwClientDataSet;
    cdsAux: TwwClientDataSet;
    cdsTMon: TwwClientDataSet;
    dsTMon: TwwDataSource;
    cdsProvCta: TwwClientDataSet;
    dsProvCta: TwwDataSource;
    cdsEquiv: TwwClientDataSet;
    dsEquiv: TwwDataSource;
    cdsCnpEgr: TwwClientDataSet;
    dsCnpEgr: TwwDataSource;
    cdsFEfec: TwwClientDataSet;
    cdsMovRec: TwwClientDataSet;
    dsMovRec: TwwDataSource;
    cdsDocPago: TwwClientDataSet;
    dsDocPago: TwwDataSource;
    cdsDetRegCob1: TwwClientDataSet;
    dsDetRegCob1: TwwDataSource;
    dsQry1: TwwDataSource;
    dsTtransaccion: TwwDataSource;
    dsDevolucionCob: TwwDataSource;
    dsTransDevol: TwwDataSource;
    dsQry2: TwwDataSource;
    dsUser: TwwDataSource;
    dsSolicitud: TwwDataSource;
    dsTRela: TwwDataSource;
    dsRegCob: TwwDataSource;
    dsAutdisk: TwwDataSource;
    dsDevolucion: TwwDataSource;
    dsCtaCtes: TwwDataSource;
    dsSolicitudA: TwwDataSource;
    MainMenu1: TMainMenu;
    ExcelApp: TExcelApplication;
    ExcelBook: TExcelWorkbook;
    WS: TExcelWorksheet;
    cdsQry6: TwwClientDataSet;
    dsQry6: TwwDataSource;
    cdsMovCnt1: TwwClientDataSet;
    dsMovCnt1: TwwDataSource;
    cdsTipDesem: TwwClientDataSet;
    dsTipdesem: TwwDataSource;
    dsCronograma: TDataSource;
    cdsCronograma: TwwClientDataSet;
    IdFTP1: TIdFTP;
    tHoraSys: TTimer;
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
    DCOM1: TSocketConnection;
    cdsPag01a: TwwClientDataSet;
    dsPag01a: TwwDataSource;
    cdsPag01b: TwwClientDataSet;
    dsPag01b: TwwDataSource;
    cdsPag02a: TwwClientDataSet;
    dsPag02a: TwwDataSource;
    cdsPag02b: TwwClientDataSet;
    dsPag02b: TwwDataSource;
    cdsPag02c: TwwClientDataSet;
    dsPag02c: TwwDataSource;
    cdsPag03a: TwwClientDataSet;
    dsPag03a: TwwDataSource;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket
// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    cdsReporteDet01: TwwClientDataSet;
    dsReporteDet01: TwwDataSource;
    cdsReporteDet02: TwwClientDataSet;
    dsReporteDet02: TwwDataSource;
    cdsReporteRem: TwwClientDataSet;
    dsReporteRem: TwwDataSource;
    cdsRound: TwwClientDataSet;
    dsRound: TwwDataSource;
// Fin HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    procedure DataModuleCreate(Sender: TObject);
    procedure AplicaDatos(wCDS: TwwClientDataSet; wNomArch : String);
    procedure ControlTran;
    procedure FiltraCDS(xxCds: TwwClientDataSet; xxSQL: String);
    procedure DataModuleDestroy(Sender: TObject);
    procedure FiltraTabla( xxCds:TwwClientDataSet; xxArchivo,xxCampo:String  );
    procedure OrdenaCDS(xxCds: TwwClientDataSet; xxTabla,xxOrden: String);
    procedure AbreCDS(xxCds: TwwClientDataSet; xxSelect: String);
    procedure cdsEjecutaReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
  private
    { Private declarations }
		SeprDec: string;
		FormatCel: array of OleVariant;

  public
    { Public declarations }
    xServicioWebGeneral:String;
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
    cIP, wOfiId, widepc, ideconex, fechorcon :String;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

    wObjetoDescr: String;
    wCodigoError : Integer;
    wObjetoForma: String;
    wObjetoNombr: String;
    wObjetoDesPr: String;
    wGrupoTmp   : String;
    wAdmin, wRepFecServ      : String;
    wAreaPersonal : String; // variable que toma el nombre de departamento
    wciades       : String; // variable que toma el nombre de Compañia
    wComponente : TControl;
 	  wTipoCambioUsar ,
//INICIO CAJ_202201_HPC
    sClose, wSRV,wTDatos, wModulo, wUsuario,wGrupo,xSgr,xTp, xReimp :string;
//FIN CAJ_202201_HPC
    wMonedaNac,wMonedaExt, wModo :string;
		wTMonExt, wTMonLoc : String;
    wTCCompra,wTCVenta : String;

    JpgFoto,JpgFirma: TJpegImage;

    StreamFoto,StreamFirma: TMemoryStream;
    xArea,xCnd,xSal,xGrabaExc,xOfiDes,xMstRn:String;
    //Inicio: DPP_201204_CAJ
     vsCobranza:String;
    //Final: DPP_201204_CAJ

// Inicio SPP_201404_CAJ          : No permitir aperturar caja, si existen dias anteriores sin cerrar
   sFechaSinCerrar : String;
// Fin SPP_201404_CAJ          : No permitir aperturar caja, si existen dias anteriores sin cerrar


    Procedure AccesosUsuarios(xxModulo,xxUsuario,xxTipo,xxForma:String);
    function BuscaObjeto( Const xNombre:String; xForm:TForm):TControl;
    function DisplayDescrip(wPrv,wTabla,wCampos,wWhere,wResult:string):string;
    function MaxSQL(const sTabla, sMxCampo, sCondicion : String ) : String;
    function StrZero(wNumero:String;wLargo:Integer):string;
    function BuscaCodMod(const sTabla, sMxCampo: String): String;
    function OperClientDataSet( cdsOrigen : TwwClientDataSet; wExpresion, wCondicion : String  ) : Double;
    procedure AccesosUsuariosR(xxModulo,xxUsuario,xxTipo:String; xxForma:TForm);
    function  FRound(xReal:double;xEnteros,xDecimal:Integer):double;
    procedure RecUltTipoCambio(var xFecha: string);
    function  NombreMes(wwMes:String):String;
    function  BuscaFechaCierre(wwCia, wwBanco, wwCCBanco : String; wwFecha: TDate ): Boolean;
    function  UltimoNum(wPrv,wTabla,wCampo,wWhere:string):string ;
    function  RecuperarTipoCambio(xFecha : TDateTime ): String ;
    Function  DisplayDescripLocal(cds : TwwClientdataset; xCodigo,xDato,xMostrar : String) : String;
    procedure abreCuentas(xCia : String) ;
    function  RecuperarDatos(xTabla,xCampos,xWhere : String): Boolean ;
    procedure SQLSelect(const xTabla, xCampos, xWhere: WideString);
    procedure RecuperaCierre(var xFecha: TDateTime; xFrecu: Integer);
    function  EquivFPago(xFAGOID , xBANCOID : STRING): String ;
    function  NumeroNoNulo(xCampo : TField ) : double ;
    function VerificaAcceso(Pass, EncDes : string): string;
    procedure LimpiaClientDataset(cds : TwwClientDataset);
    procedure LimpiaDatos();
    function FechaSys(): tDateTime;
    function HoraSys: String;
    function FechasOutPut(xFInput : tDateTime): tDateTime;
    function CrgDescrip(xCondicion, xTabla, xCampo :String):String;
    procedure CargaCronograma(xAsoId, xCreDid : String );
    procedure CrgDatos();
    procedure CrgLisFrmPag();
    function CalSalPag(xAsoid, xCreDid, xFecCalCulo, xCreCuota, xCnd, xFrmPag :String ):Currency;
    function CalSalPag_AR(xAsoid, xCreDid, xFecCalCulo, xCreCuota, xCnd, xFrmPag :String ):Currency;
    function CrgArea(xUsuario:String ):String;
    function Valores(Texto:String):Currency;
    procedure AplicaSaldoPre(xAsoId, xCreDid : String );
    function SaldoActual(xAsoId, xCreDid, xTip  : String ): Currency ;
    procedure ActSaldoPrest(xAsoId: String );
    function xIntToLletras(Numero:LongInt;Dec:Real):String;
    function DesMes(xMes:Integer; xAbr:Char):String;
    Function StrSpace(wNumero:String;wLargo:Integer):string;
    function RecuperaDatos(xTabla, xCampo, xVariable , xRecupera : String): String;
    function UltimoDia(xMes:Integer; xAno:Integer):String;
    procedure GnrCronograma(xAsoid, xCredId: String ; xTas_Int , xTas_Flt ,xMonOto: Real ; xFec_Pre : tDateTime ; xNumCuo : Integer);
    function CalculaCuota(xTas_Int , xTas_Flt ,xMonOto: Real ; xNumCuo : Integer):Currency;
    function IniFinCrono(xFec_Pre:tDateTime ; xNum_Cuo: Integer; xPrdGra,xTipPre:String):String;
    procedure HojaExcel(Tit: string; TDs: TDataSource; TDb: TDBGrid);
    procedure FormatosCeldas(N: Integer ; TDs: TDataSource);
    function CountReg(xSQL:String):Integer;
    function FormatoNumeros(xTexto:String):String;
    function UsrConsulta(xUsuario:String):Boolean;
    procedure CargasLista(xDNI:String);
    function NivelUsr(xUsuario,xTrans:String):String;
    function Ora_MontoAbn(xAsoid:String ;xFecCalCulo:String):Currency;
    function Cuota_Renta(xAsoid,xTipPre:String):Integer;
    procedure GnrCronograma_Tmp(xAsoid, xCredId: String ; xTas_Int , xTas_Flt ,xMonOto: Real ; xFec_Pre : tDateTime ; xNumCuo : Integer);
    procedure BloqReg(xUser,xAsoid,xModulo:String);
    function CalculaEdad(FechaNacimiento:string):integer;
    function Encriptar(aStr: String; aKey: Word): String;
    function Desencriptar(aStr: String; aKey: Word): String;
    function ObtenerDigitoChequeoNuevoRUC(istrPrefijo,istrValor:String):String;
    function ValInt(Texto:String):Integer;
    function CuotasSerVenc(xAsoId: String): Integer;
    function CuotasDinVenc(xAsoId: String): Integer;
    function NroEval(xAsoId:String):String;
    function VerificaCierre(xFecOpe,xOfiDes:String):Boolean;
    function VerificaApertura(xFecOpe,xOfiDes:String):Boolean;
    function VerificaCajas(xFecTrans,xOfiDes:String):Boolean;
    function CerrarAtencion(xFecOpe,xOfiDes:String):Boolean;
    procedure CargaImagenes;
    //procedure CargaDatosReniec(xDNI:String);
    function ExistImagen(xAsoId,xTipo:String):Boolean;
    function MesInteger(xFecha:String):Integer;
    procedure BorraFotos();
    function TipDes(xTipPre:String):String;
    procedure EvaluaSaldos(xAsoId, xCreDid : String );
    function NivelUsuario(xUser:String):Integer;
    function CierreCaja(xFecOpe,xOfiDes:String):Boolean;
    function ControlaEfectivo(xAsoid,xFecha,xTrans,xUsuario,xOfiDes:String;xMonto:Currency):Boolean;
    procedure ExportaGridExcel(xDataGrid: TwwDBGrid; xFileName: String);
    function isAsociadoFallecido(ICAMPO, IVALOR: string): boolean; //INICIO SAR2009-0890 - JDCRUZ //VALIDAR FALLECIDOS
    function ControlImpresion(xAsoId, xCredId, xTipo: string): Boolean;
    Function ConsultaReniec(xAsodni:String;xCodOpcion:String;xUsuReg:String;xIrReniec:Boolean): TlkJSONobject;
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
    function ObtenerIpdeNetbios(Host: string): string;
    function ComputerName: string;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
    function FTrunc_ORA( nImporte : Double; nDecimales : integer ) : Double;
    function FRoundUp_ORA( nImporte : Double; nDecimales : integer ) : Double;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos

// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
    procedure ConexionON( Usuario, DirIp, Modulo, IdeConex, IdPc : String);
    procedure ConexionOFF( Usuario, IdeConex: String);
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

  end;


var
  DM1: TDM1;
  SRV_E, SRV_D, SRV_V : String;
  xBorrar : String;
  xLogAsoid, xLogCodMo : Integer;
  wCiaDef, wTipoCambio : String;
  wRptCia, wRutaRpt, wUrqCia : String;
  xFec_Sis, xHor_Sis, wRutaFTP, wFormatFecha, wFormatHoras,  wReplacCeros, wRepFecServi, wRepTimeServi, wRepFuncDate, wRepFuncChar : String;

  procedure cdsPost(xxCds: TwwClientDataSet);
  function  MaxValue(const sDetail : String; CD : TDataSet ): String;
  function  CalcTipoCambio(sMoneda: string; dtFecha: tdatetime; sCampo : string) : string;
  function  GetSystemTimeUTC : String;
  function  DiaAperturado(xCia:string; xFecha : TDate; xCaja : String) : bool;


implementation

{$R *.DFM}
// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
uses MsgDlgs, CAJ001, CAJ201a, CAJ201b, CAJ301, CAJ401a, CAJ100,CAJF001,
//INICIO CAJ_202201_HPC
  CAJ020, CAJ401G;
//FIN CAJ_202201_HPC

function TDM1.ObtenerIpdeNetbios(Host: string): string;
var
  WSAData: TWSADATA;
  HostEnt: phostent;
begin
  Result:= '';
  if WSAStartup(MAKEWORD(1, 1), WSADATA) = 0 then
  begin
    HostEnt:= gethostbyname(PChar(Host));
    if HostEnt <> nil then
      Result:= String(inet_ntoa(PInAddr(HostEnt.h_addr_list^)^));
    WSACleanup;
  end;
end;

function TDM1.ComputerName: string;
var
  Buffer: array[ 0..100 ] of Char;
  MaxSize: Cardinal ;
begin
  MaxSize := SizeOf( Buffer );
  if not GetComputerName( @Buffer, MaxSize ) then
    raise Exception.Create( 'No puedo determinar el nombre de la máquina' );
  Result := StrPas( @Buffer );
end;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket



function CalcTipoCambio(sMoneda: string; dtFecha: tdatetime; sCampo : string) : string;
var
	sSQL : string;
begin
	result := '';
	if dtFecha = 0 then exit;
  if trim(sMoneda)='' then exit;
  sSQL := 'SELECT ' +sCampo+ ' FROM TGE107 WHERE TMONID=' +quotedStr(dm1.wTMonExt);
  if (SRV_D = 'DB2NT') or (SRV_D = 'DB2400') then
    sSQL := sSQL + ' AND FECHA=DATE(' +quotedStr(formatdatetime(wFormatFecha,dtFecha))+ ')'
  else
	if SRV_D = 'ORACLE' then
    sSQL := sSQL + ' AND FECHA=(' +quotedStr(formatdatetime(wFormatFecha,dtFecha))+ ')';
  DM1.cdsSQL.close;
  DM1.cdsSQL.DataRequest(sSQL);
  DM1.cdsSQL.open;
  result := DM1.cdsSQL.fieldbyName(wTipoCambio).asString;
end;

procedure cdsPost( xxCds:TwwClientDataSet);
var
  i:integer;
begin
  for i:=0 to xxCds.Fields.Count-1 do
  begin
    if xxCds.Fields[i].Classtype=TStringField then
    begin
      if xxCds.Fields[i].AsString='' then xxCds.Fields[i].clear;
    end;
    if xxCds.Fields[i].Classtype=TMemoField then
    begin
      if xxCds.Fields[i].AsString='' then xxCds.Fields[i].AsString:='.';
    end;
  end;
end;

function MaxValue(const sDetail: String; CD: TDataSet): String;
var
	iMx : LongInt;
 	bmk : TBookMark;
 	dsI, dsE : Boolean;
begin

	iMx := 0;
  bmk:=Nil;
  CD.DisableControls;
  dsI := (CD.State = dsInsert);
  dsE := (CD.State = dsEdit);
  if CD.RecordCount > 0 then
  begin
  	if dsE then bmk:=CD.GetBookmark;
  	if dsI or dsE then CD.Cancel;

  	CD.First;
  	while not CD.Eof do
  	begin
    	if CD.FieldByName(sDetail).isNull then
      	iMx := 0
    	else
      if (CD.FieldByName(sDetail).AsInteger > iMx) and (CD.FieldByName(sDetail).AsInteger <> 999) then
      	iMx := CD.FieldByName(sDetail).AsInteger;
    	CD.Next;
  	end;
  	if dsI then
    	CD.Insert
  	else
  	if dsE then
    	CD.Edit;
  	if dsE then
  	begin
    	CD.GotoBookmark(bmk);
    	CD.FreeBookmark(bmk);
  	end;
  end;
  CD.EnableControls;
  Result := IntToStr(iMx+1);
end;

function GetSystemTimeUTC : String;
var
   stSystemTime : TSystemTime;
begin
   Windows.GetSystemTime(stSystemTime);
   Result := DateTimeToStr( SystemTimeToDateTime( stSystemTime ) );
end;

function TDM1.OperClientDataSet( cdsOrigen : TwwClientDataSet; wExpresion, wCondicion : String  ) : Double;
var
  cdsClone    : TwwClientDataSet;
  bmk         : TBookmark;
  Agg         : TAggregate;
begin
  result := 0;
  if trim(wExpresion)= '' then Exit;
  bmk:=cdsOrigen.GetBookmark;
  cdsClone    := TwwClientDataSet.Create(nil);
  try
    with cdsClone do
    begin
      CloneCursor(cdsOrigen,True);

      Agg := Aggregates.Add;
      Agg.AggregateName := 'OPER';
      Agg.Expression := wExpresion;
      Agg.Active := True;

      if Trim(wCondicion)<>'' then
      begin
        Filtered     := False;
        Filter       := wCondicion;
        Filtered     := True;
      end;
      if Aggregates.Items[Aggregates.IndexOf('OPER')].Value <> NULL then
         result := Aggregates.Items[Aggregates.IndexOf('OPER')].Value;
      Aggregates.Clear;
    end;
    cdsOrigen.GotoBookmark(bmk);
    cdsOrigen.FreeBookmark(bmk);
  finally
    cdsClone.Free;
  end;
end;

// Inicio SPP_201401_CAJ  - Cambio a DBExpress y Socket
procedure TDM1.DataModuleCreate(Sender: TObject);
var
  xWhere, xSQL : String;
  inifile : TIniFile;
begin
  // <>'' Cuando el servidor se ejecuta Localmente
  //  =''  Ejecucion Servidor Remoto
  DCOM1.Connected:=False;

  // LEE LOS DATOS DE CONEXION
  if ParamStr(1)='' then
  begin
     inifile:=TIniFile.Create('C:\SOLExes\DM_Conf_CLI.ini');
     DCOM1.Address:=IniFile.ReadString('TCPIP','ADDRESS','');
     //DCOM1.ComputerName:=IniFile.ReadString('TCPIP','ADDRESS','');
     wSRV:=IniFile.ReadString('MOTOR','NAME','');
     xServicioWebGeneral:= IniFile.ReadString('APIWEB','GENERAL','');
  end;

  // OBTIENE EL IP DE LA PC
  try
      cIP:= ObtenerIpdeNetbios( computerName);
  except
      ShowMessage( 'ERROR de Conexión.');
      DCOM1.Connected:=False;
      Exit;
  end;

  // Conexion con la Aplicación Servidor
  try
     DCOM1.Connected:=true;
  except
     ShowMessage( 'ERROR de Conexión.');
     Exit;
  end;

  // Accesos al Sistemas
  wModulo := 'CAJ';
  sClose  := '0';
  FCtrlAcceso := TFCtrlAcceso.Create(Application);
  FCtrlAcceso.ShowModal;
  if FCtrlAcceso.cAccesoSistema='S' then
  begin
     // SI Ingreso al Sistema
     wUsuario := FCtrlAcceso.dbeUsuario.Text;
     FCtrlAcceso.free;
  end
  else
  begin
     // NO Ingreso al Sistema
     sClose:='1';
     DCOM1.Connected:=False;
     FCtrlAcceso.free;
     Exit;
  end;

  // por realizar la conexion
  if sClose<>'1' then
  begin
     //DM1.wAdmin:=FAccesos.wAdmin;
     //DM1.wGrupo:=FAccesos.wGrupo;

     //** hallo la ruta de acceso para las tablas DBF (para la recepcion del FTP)
     //DM1.DCOM1.AppServer.RutaViaFTP(wRutaFTP);

// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
     // DETERMINA NRO DE IDENTIFICADOR PARA GRABAR EN ARCHIVO LOG DE ACCESOS
     xSQL := 'SELECT TO_CHAR(SYSDATE,''YYYYMMDDHH24MISS'') IDE FROM DUAL';
     cdsQry.Close;
     cdsQry.DataRequest(xSQL);
     cdsQry.Open;
     ideconex  := cdsQry.FieldByName('IDE').AsString;
     ConexionON( DM1.wUsuario, cIP, wModulo, IdeConex, computerName);
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja


     wTipoCambioUsar := 'TCAMVOV';
     wAreaPersonal := 'Unidad de Caja';
     xwhere := 'CNTCONSOL='+quotedstr('S');
     wciades := DM1.DisplayDescrip('prvSQL','TGE101','CIADES',xWhere,'CIADES');
     wCiaDef := '02';
     xBorrar:='0';
     wTCCompra := 'TCAMVBC' ;
     wTipoCambio := 'TCAMVBC';
     cdsUsuarios.Open;
     cdsGrupos.Open;
     cdsMGRupo.Open;
     cdsAcceso.Open;
     xLogAsoid   :=  10;
     xLogCodMo   :=  10;
     DM1.cdsSexo.Close;
     xSQL := 'SELECT ''M'' SEXO, ''MASCULINO'' DESCRIP FROM TGE101 '
           +  'UNION '
           + 'SELECT ''F'' SEXO, ''FEMENINO'' DESCRIP FROM TGE101';
     DM1.cdsSexo.DataRequest(xSQL);
     DM1.cdsSexo.Open;
     wTMonExt:= displaydescrip('prvTGE','TGE103','TMONID','TMON_LOC='+quotedStr('E'),'TMONID');
     wTMonLoc:= displaydescrip('prvTGE','TGE103','TMONID','TMON_LOC='+quotedStr('L'),'TMONID');
     DM1.DisplayDescrip('prvTGE','SOLCONFIG','*','','SRV_DB');
     SRV_E     := dm1.cdsqry.fieldbyname('SRV_EQUIP').AsString;
     SRV_D     := dm1.cdsqry.fieldbyname('SRV_DB').AsString;
     SRV_V     := dm1.cdsqry.fieldbyname('SRV_VERS').AsString;
     wRptCia   := dm1.cdsqry.fieldbyname('RPTCIA').AsString;
     wRutaRpt := ExtractFilePath(Application.ExeName)+'SOLFORMATOS\'+DM1.wModulo+'\'+wRptCia;
     if SRV_D = 'DB2400' then
     begin
        wFormatFecha :='YYYY-MM-DD';
        wReplacCeros :='COALESCE';
        wRepFecServi :='CURRENT DATE';
        wRepFecServ  :='CURRENT DATE';
        wRepFuncDate :='DATE(';
     end
     else
     if SRV_D = 'ORACLE' then
     begin
        wFormatFecha :='DD/MM/YYYY';
        wFormatHoras :='HH24:MI:SS';
        wReplacCeros :='NVL';
        wRepFecServi :='SYSDATE';
        wRepFecServ  :='SYSDATE';
        wRepTimeServi:='SYSDATE';
        wRepFuncDate :='TO_DATE(';
        wRepFuncChar :='TO_CHAR(';
     end
     else
     if SRV_D = 'DB2NT' then
     begin
        wFormatFecha :='DD/MM/YYYY';
        wReplacCeros :='COALESCE';
        wRepFecServi :='CURRENT DATE';
        wRepFuncDate :='DATE(';
     end;

     FPrincipal:=TFPrincipal.Create(self);
     try
        FPrincipal.ShowModal;
     finally
        FPrincipal.free;
     end;
  end
  else
  begin
     if DM1<>nil then
        dm1.DCOM1.Connected:=False;
     Application.Terminate;
  end;
end;
// Fin  SPP_201401_CAJ  - Cambio a DBExpress y Socket

Procedure TDM1.AccesosUsuarios(xxModulo,xxUsuario,xxTipo,xxForma:String);
begin
  if Trim(cdsUsuarios.FieldByName('GRUPOID').AsString) = '' then
  begin
    cdsUsuarios.SetKey;
    cdsUsuarios.FieldByName('USERID').AsString := xxUsuario;
    If not cdsUsuarios.GotoKey then Exit;
  end;

  DM1.cdsGrupos.Filter := '';
  If xxTipo='1' then
  begin
    cdsGrupos.Filter:='GRUPOID='+''''+cdsUsuarios.FieldByName('GRUPOID').AsString+''''+' AND '
                     +'MODULOID='+''''+xxModulo+''''+' AND '
                     +'TIPO='+''''+xxTipo+'''';
    cdsGrupos.Filtered := True;
    cdsGrupos.First;
    While not cdsGrupos.Eof do
    begin
      wComponente := BuscaObjeto( cdsGrupos.FieldByName('OBJETO').AsString, Screen.ActiveForm);
      wComponente.Enabled := False;
      cdsGrupos.Next;
    end;
  end;

  If xxTipo='2' then
  begin
    cdsGrupos.Filter:='GRUPOID=' +''''+cdsUsuarios.FieldByName('GRUPOID').AsString+''''+' AND '
                     +'MODULOID='+''''+xxModulo+''''+' AND '
                     +'FORMA='   +''''+xxForma +''''+' AND '
                     +'TIPO='    +''''+xxTipo  +'''';
    cdsGrupos.Filtered := True;
    cdsGrupos.First;
    While not cdsGrupos.Eof do
    begin
      wComponente := BuscaObjeto(cdsGrupos.FieldByName('OBJETO').AsString, Screen.ActiveForm );
      If (wComponente.Name='Z2bbtnModifica') or
         (wComponente.Name='Z2bbtnConsulta') then
        wComponente.Enabled := False
      else
      begin
        wComponente.Visible := False;
      end;
      cdsGrupos.Next;
    end;
  end;
end;

function TDM1.BuscaObjeto( Const xNombre:String; xForm:TForm):TControl;
var
  ic : Integer;
begin
  ic := xForm.ComponentCount-1;
  while (xForm.Components[ic].Name<>xNombre) and (ic>-1) do
  begin
    Dec(ic);
  end;
  If xForm.Components[ic].Name=xNombre then
    Result := TControl( xForm.Components[ic])
  else
    Result:=Nil;
end;

function TDM1.DisplayDescrip(wPrv,wTabla,wCampos,wWhere,wResult:string):string;
var
  xSQL : string;
begin
  xSQL := '';
  xSQL := 'SELECT '+wCampos+' FROM '+wTabla;
  if length(wWhere)>0 then xSQL:=xSQL+' WHERE '+wWhere;
  cdsQry.Close;
  cdsQry.IndexFieldNames:='';
  cdsQry.DataRequest(xSQL);
  cdsQry.Open;
  result:=cdsQry.FieldByName(wResult).Asstring;
end;

procedure TDM1.ControlTran;
begin
  if (cdsAso.ChangeCount > 0) or (cdsAso.Modified) then
    AplicaDatos(cdsAso,'ASOCIADOS');
  if (cdsDLabo.ChangeCount > 0) or (cdsDLabo.Modified) then
    AplicaDatos(cdsDLabo,'DLABO');
	if (cdsDFam.ChangeCount > 0) or (cdsDFam.Modified) then
    AplicaDatos(cdsDFam,'DFAM');
	if (cdsCtasBco.ChangeCount > 0) or (cdsCtasBco.Modified) then
    AplicaDatos(cdsCtasBco,'CTASBCO');
	if (cdsResol.ChangeCount > 0) or (cdsResol.Modified) then
    AplicaDatos(cdsResol,'RESOL');
	if (cdsDSocioE.ChangeCount > 0) or (cdsDSocioE.Modified) then
    AplicaDatos(cdsDSocioE,'DSOCIOE');

	if (cdsRegCob.ChangeCount > 0) or (cdsRegCob.Modified) then
    AplicaDatos(cdsRegCob,'REGCOB');

  if (cdsAutdisk.ChangeCount > 0)   or (cdsAutdisk.Modified) then
    AplicaDatos( DM1.cdsAutdisk, 'AUTDISK'   );

  if (cdsCobxUse.ChangeCount > 0)   or (cdsCobxUse.Modified) then
    AplicaDatos( DM1.cdsCobxUse, 'COBXUSE'   );

	if (cdsDetRegCob.ChangeCount > 0) or (cdsDetRegCob.Modified) then
    AplicaDatos(cdsDetRegCob,'DETREGCOB');

	if (cdsDetRegCob1.ChangeCount > 0) or (cdsDetRegCob1.Modified) then
    AplicaDatos(cdsDetRegCob1,'DETREGCOB');

	if (cdsRepresentante.ChangeCount > 0) or (cdsRepresentante.Modified) then
    AplicaDatos(cdsRepresentante,'REPRESENTANTE');
end;

procedure TDM1.AplicaDatos(wCDS: TwwClientDataSet; wNomArch : String);
var
  Delta, Results, OwnerData : OleVariant;
  ErrorCount : Integer;
begin
   ErrorCount := 1;
   if (wCDS.Modified) or (wCDS.changeCount>0) then
   begin
      if VarIsEmpty( wCDS.Delta ) then Exit;
      wCDS.CheckBrowseMode;
      Results:=DCOM1.AppServer.AS_ApplyUpdates(wCDS.ProviderName,wCDS.Delta,-1,
																ErrorCount,OwnerData);
      cdsResultSet.Data := Results;
      wCDS.Reconcile(Results);
   end;
   if ErrorCount<>0 then
   begin
      Showmessage('Error en Actualización de Data')
   end

end;

procedure TDM1.Filtracds(xxCds: TwwClientDataSet; xxSQL: String);
begin
  if Length( xxSQL )>0 then
  begin
    xxCds.Close;
    xxCds.DataRequest( xxSQL );
  end;
  xxCds.Open;
end;

function TDM1.MaxSQL(const sTabla, sMxCampo, sCondicion : String): String;
var
	xnum : integer;
  sSQL, sWhere : String;
	D, M, Y : Word;
begin
	DecodeDate(Date, Y, M, D);
	sWhere:='WHERE '+sMxCampo+' not like (''%A%'') and '+sMxCampo+' not like (''%B%'') and '+sMxCampo+' not like (''%C%'') '+
            'and '+sMxCampo+' not like (''%D%'') and '+sMxCampo+' not like (''%E%'') and '+sMxCampo+' not like (''%F%'') '+
            'and '+sMxCampo+' not like (''%G%'') and '+sMxCampo+' not like (''%H%'') and '+sMxCampo+' not like (''%I%'') '+
            'and '+sMxCampo+' not like (''%J%'') and '+sMxCampo+' not like (''%K%'') and '+sMxCampo+' not like (''%L%'') '+
            'and '+sMxCampo+' not like (''%M%'') and '+sMxCampo+' not like (''%N%'') and '+sMxCampo+' not like (''%O%'') '+
            'and '+sMxCampo+' not like (''%P%'') and '+sMxCampo+' not like (''%Q%'') and '+sMxCampo+' not like (''%R%'') '+
            'and '+sMxCampo+' not like (''%S%'') and '+sMxCampo+' not like (''%T%'') and '+sMxCampo+' not like (''%U%'') '+
						'and '+sMxCampo+' not like (''%V%'') and '+sMxCampo+' not like (''%W%'') and '+sMxCampo+' not like (''%X%'') '+
						'and '+sMxCampo+' not like (''%Y%'') and '+sMxCampo+' not like (''%Z%'') ';
  if (SRV_D = 'DB2NT') or (SRV_D = 'DB2400') then
    sWhere:=sWhere+'and '+SMXCAMPO+' <> '''' '
  else
  if SRV_D = 'ORACLE' then
    sWhere:=sWhere+'and NVL('+SMXCAMPO+',''VACIO'') <> ''VACIO'' ';
  if Length(Trim(sCondicion))>0 then
  sWhere:=sWhere+'and '+sCondicion;

  if (SRV_D = 'DB2NT') or (SRV_D = 'DB2400') then
  	sSQL:='SELECT MAX(CAST(COALESCE('+SMXCAMPO+',''0'') AS DECIMAL(10))) AS X FROM '+sTabla+' '+ sWhere
  else
  if SRV_D = 'ORACLE' then
  	sSQL:='SELECT MAX(TO_NUMBER('+SMXCAMPO+')) AS X FROM '+sTabla+' '+ sWhere;

  cdsQry.Close;
  cdsQry.DataRequest(sSQL);
  cdsQry.Open;
  if cdsQry.FieldByName('X').IsNull then
    result := '1'
  else
  begin
    xnum := StrToInt(Trim(cdsQry.FieldByName('X').AsString));
    result := IntToStr(xnum+1);
  end;

end;

procedure TDM1.DataModuleDestroy(Sender: TObject);
begin
// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
   // ENVIA PARAMETROS DE LA PC DEL USUARIO HACIA LA APLICACION SERVIDOR
   try
      if ideconex<>'' then
         ConexionOFF( wUsuario, ideconex);
   except
   end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja

  cdsUsuarios.Close;
  cdsGrupos.Close;
  cdsMGRupo.Close;
  cdsAcceso.Close;
  DM1.DCOM1.Connected:=False;
end;

function TDM1.StrZero(wNumero:String;wLargo:Integer):string;
var
  i : integer;
  s, xTemp : string;
begin
  s := '';
  for i:=1 to wLargo do
  	s := s+'0';
  s := s+trim(wNumero);
  xTemp := copy(s,length(s)-(wLargo-1),wLargo);
	result := xTemp;
end;

procedure TDM1.FiltraTabla( xxCds:TwwClientDataSet; xxArchivo, xxCampo : String  );
var
  xFiltro, xSQL2 : String;
begin
  DM1.cdsAcceso.Open;
  DM1.cdsAcceso.Filtered := False;
  DM1.cdsAcceso.Filter   := '';
  DM1.cdsAcceso.Filter   := 'NTABLA='+''''+xxArchivo+'''';
  DM1.cdsAcceso.Filtered := True;
  xFiltro := '';
  DM1.cdsAcceso.First;
  while not DM1.cdsAcceso.Eof do
  begin
    if Length(xFiltro) = 0 then
      xFiltro:=xxCampo+'='+''''+DM1.cdsAcceso.FieldByName('CODIGO').AsString+''''
    else
      xFiltro:=xFiltro+' OR '+xxCampo+'='+''''+DM1.cdsAcceso.FieldByName('CODIGO').AsString+'''';
    DM1.cdsAcceso.Next;
  end;

  xSQL2 := 'SELECT * FROM '+ xxArchivo;

  if Length(xFiltro) > 0 then
    xSQL2:=xSQL2+' WHERE '+xFiltro;

  If Length(xxCampo) > 0 then
    xSQL2:=xSQL2+' ORDER BY '+xxCampo;

  xxCds.Close;
  xxCds.DataRequest( xSQL2 );
  xxCds.Open;
  //FAccesos.pbTablas.Position := FAccesos.pbTablas.Position + 1;
end;

function TDM1.BuscaCodMod(const sTabla, sMxCampo: String): String;
var
  sSQL : String;
  xInt : Integer;
  iContador : Integer ;
begin

  sSQL :=
       ' SELECT TO_NUMBER(ASOCODAUX) CORRELATIVO ' +
       ' FROM  APO201 ' +
       ' WHERE ASOCODMOD='+QuotedStr(SMXCAMPO) +
             ' AND LENGTH(TRIM(ASOCODAUX)) = 2 ' +
             ' AND ASCII(SUBSTR(ASOCODAUX,1,1)) >= 48 ' +
             ' AND ASCII(SUBSTR(ASOCODAUX,1,1)) <= 57 ' +
             ' AND ASCII(SUBSTR(ASOCODAUX,2,1)) >= 48 ' +
             ' AND ASCII(SUBSTR(ASOCODAUX,2,1)) <= 57 ' +
             ' AND TO_NUMBER(ASOCODAUX) > 0 ' +
       ' GROUP BY TO_NUMBER(ASOCODAUX) ' +
       ' ORDER BY 1 ' ;

  cdsQry.Close;
  cdsQry.DataRequest(sSQL);
  cdsQry.Open;

  if cdsQry.RecordCount = 0 then
     result := '01'
  else
  begin
     iContador := 1 ;
     while not dm1.cdsQry.eof do
     begin
       if iContador <> dm1.cdsQry.FieldByName('CORRELATIVO').AsInteger then
         break ;
       Inc(iContador);
       dm1.cdsQry.Next ;
     end ;
     result :=  StrZero(inttostr(iContador),2);
  end ;

end;

procedure TDM1.OrdenaCDS(xxCds: TwwClientDataSet; xxTabla,xxOrden: String);
var
  xxSQL:string;
begin
  xxSQL:='SELECT * FROM '+xxTabla+' ORDER BY '+xxOrden;
  xxCds.Close;
  xxCds.DataRequest( xxSQL );
  xxCds.Open;
end;

procedure TDM1.AbreCDS(xxCds: TwwClientDataSet; xxSelect: String);
begin
  xxCds.Close;
  xxCds.DataRequest( xxSelect );
  xxCds.Open;
end;

procedure TDM1.AccesosUsuariosR(xxModulo,xxUsuario,xxTipo:String; xxForma:TForm);
begin
  if Trim(cdsUsuarios.FieldByname('GRUPOID').AsString)='' then
  begin
    cdsUsuarios.SetKey;
    cdsUsuarios.FieldByname('USERID').AsString := xxUsuario;
    if not cdsUsuarios.GotoKey then
      Exit;
  end;

  cdsGrupos.Filter := '';
  If xxTipo = '1' then
  begin
    cdsGrupos.Filter:='GRUPOID='+''''+cdsUsuarios.FieldByname('GRUPOID').AsString+''''+' AND '
                     +'MODULOID='+''''+xxModulo+''''+' AND '
                     +'TIPO='+''''+xxTipo+'''';
    cdsGrupos.Filtered := True;
    if (DM1.wAdmin='S') or (DM1.wAdmin='P') then
      Exit;
    cdsGrupos.First;
    While not cdsGrupos.Eof do
    begin
      wComponente := BuscaObjeto( cdsGrupos.FieldByName('OBJETO').AsString, xxForma );
      wComponente.Enabled := False;
      cdsGrupos.Next;
    end;
  end;

  If xxTipo='2' then
  begin
    cdsGrupos.Filter:='GRUPOID=' +''''+cdsUsuarios.FieldByname('GRUPOID').AsString+''''+' AND '
                     +'MODULOID='+''''+xxModulo                +''''+' AND '
                     +'FORMA='   +''''+xxForma.Name            +''''+' AND '
                     +'TIPO='    +''''+xxTipo                  +'''';
    cdsGrupos.Filtered := True;

    if (DM1.wAdmin='S') or (DM1.wAdmin='P') then Exit;

    cdsGrupos.First;
    While not cdsGrupos.Eof do
    begin
      wComponente := BuscaObjeto(cdsGrupos.FieldByName('OBJETO').AsString, xxForma );
      If (wComponente.Name='Z2bbtnModifica') or
         (wComponente.Name='Z2bbtnConsulta') then
        wComponente.Enabled := False
      else
      begin
        wComponente.Visible := False;
      end;
      cdsGrupos.Next;
    end;
  end;
end;

function TDM1.FRound(xReal: double; xEnteros, xDecimal: Integer): double;
Var
  xParteDec,xflgneg   : String;
  xDec: Integer;
  xMultiplo10, xUltdec, xNReal, xPDec : Double;
begin
  Result:=0;
  xflgneg:='0';
  xMultiplo10:=0;

  if xReal<0 then
  begin
  xflgneg:='1';
  xReal:=xReal*-1;
  end;
  xReal := strtofloat(floattostr(xReal));

  if xReal=0 then exit;
	// primer redondeo a un decimal + de lo indicado en los parámetros
  xDec := xDecimal+1;
  if xDec=0 then xMultiplo10:=1;
  if xDec=1 then xMultiplo10:=10;
  if xDec=2 then xMultiplo10:=100;
  if xDec=3 then xMultiplo10:=1000;
  if xDec=4 then xMultiplo10:=10000;
  if xDec=5 then xMultiplo10:=100000;
  if xDec=6 then xMultiplo10:=1000000;
  if xDec=7 then xMultiplo10:=10000000;

  xNreal := strtofloat(floattostr(xReal*xMultiplo10));
  xPdec  := int(strtofloat(floattostr(xReal)))*xMultiplo10;
  xPdec  := xNReal - xPDec;

  xPDec  := int(xPDec);
  xParteDec := floattostr(xPDec);
  if length(xParteDec)<xDec then
     xParteDec:=strZero(xParteDec,xDec);


  if length(xParteDec)>=xDec then
     xultdec:=  strtofloat(copy(xParteDec,xDec,1))
  else begin
     xUltDec := 0;
  end;
  xNReal := strtofloat(floattostr(xReal*xMultiplo10/10));
  xNReal := int(xNReal);
  if xultdec>=5 then xNReal := xNReal+1;

  if xflgneg='1' then
  begin
  Result := (xNReal/(xMultiplo10/10))*-1;
  end
  else
  begin
  Result := xNReal/(xMultiplo10/10);
  end;
end;

procedure TDM1.RecUltTipoCambio(var xFecha: string);
var
  xSQL : String ;
begin
  xSQL :='SELECT * FROM TGE107 '+
         'WHERE FECHA=(SELECT MAX(FECHA) '+
         'FROM TGE107 '+
         'WHERE FECHA<='+wRepFuncDate+quotedstr(copy(xFecha,1,10))+')) '+
         'AND TMONID='''+ wTmonExt + ''''             ;
  DM1.cdsQry.close;
  DM1.cdsQry.dataRequest(xSQL);
  DM1.cdsQry.Open;
end;

function TDM1.NombreMes(wwMes: String): String;
begin
   If StrToInt(wwMes) = 1 Then Result := 'Enero';
   If StrToInt(wwMes) = 2 Then Result := 'Febrero';
   If StrToInt(wwMes) = 3 Then Result := 'Marzo';
   If StrToInt(wwMes) = 4 Then Result := 'Abril';
   If StrToInt(wwMes) = 5 Then Result := 'Mayo';
   If StrToInt(wwMes) = 6 Then Result := 'Junio';
   If StrToInt(wwMes) = 7 Then Result := 'Julio';
   If StrToInt(wwMes) = 8 Then Result := 'Agosto';
   If StrToInt(wwMes) = 9 Then Result := 'Setiembre';
   If StrToInt(wwMes) = 10 Then Result := 'Octubre';
   If StrToInt(wwMes) = 11 Then Result := 'Noviembre';
   If StrToInt(wwMes) = 12 Then Result := 'Diciembre';
end;

function TDM1.BuscaFechaCierre(wwCia, wwBanco, wwCCBanco: String; wwFecha: TDate): Boolean;
var
   xSQL, wwAnoMM : String;
   xAnoD, xDiaD, xMesD : word;
begin

	 DecodeDate( wwFecha, xAnoD, xMesD, xDiaD );

   wwAnoMM:=DM1.StrZero( IntToStr( xAnoD ), 4 )+DM1.StrZero( IntToStr( xMesD ), 2 );

   xSQL := 'Select ANOMM from CAJA402  where CIAID='+quotedstr(wwCia)
            +' and BANCOID='+quotedstr(wwBanco);
   if length(wwCCBanco)>0 then
      xSQL := xSQL+' and CCBCOID='+quotedstr(wwCCBanco);
   DM1.cdsRec.Filter:='';
   DM1.cdsRec.IndexFieldNames:='';
   DM1.cdsRec.Close;
   DM1.cdsRec.DataRequest(xSQL);
   DM1.cdsRec.Open;
   if DM1.cdsRec.RecordCount>0 then
   begin
      DM1.cdsRec.IndexFieldNames:='ANOMM';
      DM1.cdsRec.Last;
      if Strtoint(DM1.cdsRec.FieldByName('ANOMM').AsString)>=strtoint(wwAnoMM) then
         result:=true
      else
         result:=false;
   end
   else
      result:=false;
   DM1.cdsRec.Filter:='';
   DM1.cdsRec.IndexFieldNames:='';
   DM1.cdsRec.Close;
end;

function DiaAperturado(xCia:string; xFecha : TDate; xCaja : String) : bool;
var
  sfecha,ssql : string;
begin
  sFecha := formatdatetime(wFormatFecha,xFecha);
  ssql := 'BANCOID='+quotedstr(xCaja);
  // Si es Caja
  if dm1.DisplayDescrip('prvQry2','TGE105','BCOTIPCTA',ssql,'BCOTIPCTA') = 'C' then
  begin
    // se filtra ´por la caja y la fecha
    ssql:='SELECT * FROM CAJA310 '
         +'WHERE CIAID='+QuotedStr(xCia)+' AND BANCOID='+quotedstr(xCaja)+' AND STFECHA='+quotedstr(sfecha)
         +' ORDER BY STFECHA';
    dm1.cdsQry2.Close;
    dm1.cdsQry2.DataRequest(ssql);
    dm1.cdsQry2.Open;
    // si el campo es nulo o en blanco
    if (dm1.cdsQry2.fieldbyname('STSALDOINIC').AsString = '') or
       (dm1.cdsQry2.fieldbyname('STSALDOINIC').AsString = null) then
    begin
       // es porque no ha sido aperturado
      errormsg('Error','El Día no se encuentra aperturado');
      result := False;
    end
    else result := true; // caso contrario, el día esta aperturado
  end
  else
    result := true; // caso contrario, porque no es caja
end;

function TDM1.UltimoNum(wPrv, wTabla, wCampo, wWhere: string): string;
var
  xSQL : string;
begin
  xSQL := 'SELECT MAX('+wCampo+') ULTNUM FROM '+wTabla;
  if length(wWhere)>0 then xSQL:=xSQL+' WHERE '+wWhere;
  cdsQry.Close;
  //cdsQry.ProviderName:=wPrv;
  cdsQry.DataRequest(xSQL);
  cdsQry.Open;
  If (cdsQry.FieldbyName('ULTNUM').value = null) or (cdsQry.FieldbyName('ULTNUM').AsString = '') then
    result:='1'
  else
    result:=inttostr(cdsQry.FieldbyName('ULTNUM').asInteger+1);
end;

function TDM1.RecuperarTipoCambio(xFecha: TDateTime): String;
var
  xFechaFormato : string ;
begin
  xFechaFormato := Formatdatetime(wFormatFecha,xFecha) ;
  RecUltTipoCambio(xFechaFormato);

  if cdsQry.RecordCount <> 0 then
  begin
    if not dm1.cdsQry.FieldByName(wTipoCambioUsar).isnull then
      Result := dm1.cdsQry.FieldByName(wTipoCambioUsar).AsString
    else
      Result := '0.00' ;
  end
  else
  begin
    Result := '0.00' ;
  end ;
end;

function TDM1.DisplayDescripLocal(cds: TwwClientdataset; xCodigo, xDato, xMostrar: String): String;
begin
  if cds.Locate(xcodigo,VarArrayOf([xDato]),[]) then
    Result := cds.fieldbyname(xMostrar).AsString
  else
    Result := '' ;
end;

procedure TDM1.abreCuentas(xCia: String);
var
  xSQL : String  ;
begin
  if not cdsCuentas.Active then
  begin
    xSQL := 'SELECT CUENTAID, CTADES,CTAABR FROM TGE202 '+
            'WHERE CTA_DET=''S'' AND CIAID='+quotedstr(xCia);
    cdsCuentas.close;
    cdsCuentas.DataRequest(xSQL);
    cdsCuentas.Open;
  end;
end;

function TDM1.RecuperarDatos(xTabla, xCampos, xWhere: String): Boolean;
begin
  DM1.SQLSelect(xTabla,xCampos,xWhere);
  DM1.cdsRec.active := False ;
  DM1.cdsRec.active := True ;

  if DM1.cdsRec.RecordCount=0 then
    Result := False
  else
    Result := True ;
end;

procedure TDM1.SQLSelect(const xTabla, xCampos, xWhere: WideString);
var
  xSQL : String ;
begin
  if xWhere = '' then
    xSQL := 'SELECT '+xCampos+ ' FROM '+ xTabla
  else
    xSQL := 'SELECT '+xCampos+ ' FROM '+ xTabla +' WHERE '+xWhere ;
  DM1.cdsRec.close;
  DM1.cdsRec.dataRequest(xSQL);
end;

procedure TDM1.RecuperaCierre(var xFecha: TDateTime; xFrecu: Integer);
begin
  if RecuperarDatos( 'CAJA309','FECCIERRE, FRECUCIERRE','FACTIVO = ''S''' ) then
  begin
    xFecha := dm1.cdsRec.fieldbyname('FECCIERRE').asdatetime ;
    xFrecu := dm1.cdsRec.fieldbyname('FRECUCIERRE').AsInteger  ;
  end
  else
  begin
    xFecha := 0 ;
    xFrecu := 0 ;
  end ;
end;

function TDM1.EquivFPago(xFAGOID, xBANCOID: STRING): String;
begin
  cdsEquiv.Open;
  if cdsEquiv.Locate('FPAGOID;BANCOID',VarArrayOf([xFAGOID,xBANCOID]),[]) then
    Result := cdsEQuiv.fieldbyname('EQUIID').AsString
  else
    Result := '' ;
end;

function TDM1.NumeroNoNulo(xCampo: TField): double;
begin
  if not xCampo.IsNull then
    Result := xCampo.asFloat
  else
    Result := 0;
end;

function TDM1.VerificaAcceso(Pass, EncDes: string): string;
begin
// Inicio: SPP_201403_CAJ
    { if EncDes='0' then
        result:=FAccesos.DesEncripta(Pass)
     else
        result:=FAccesos.Encripta(Pass);
    } 
// Fin: SPP_201403_CAJ  
end;

procedure TDM1.cdsEjecutaReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  Action := HandleReconcileError(DataSet, UpdateKind, E);
end;

procedure TDM1.LimpiaClientDataset(cds: TwwClientDataset);
begin
   with cds do
   begin
     IndexFieldNames := '' ;
     Filter := '' ;
     Filtered := False ;
     if active then
       Close ;
   end ;
end;

//Eduardo Alva Aliaga
//Inicio
function TDM1.CrgDescrip(xCondicion, xTabla, xCampo : String): String;
begin
   cdsQry.Close;
   cdsQry.DataRequest('Select * From '+xTabla+' Where '+xCondicion);
   cdsQry.Open;
   If cdsQry.RecordCount=1 Then
      Result:=cdsQry.fieldbyname(xCampo).AsString
   Else
      Result:='';
   cdsQry.Close;
end;




procedure TDM1.CrgDatos;
var xAsoId,xCondicion:String;
begin
xAsoId:=DM1.cdsAso.FieldByName('ASOID').AsString;


If (DM1.xSgr<>'APO') and (DM1.xSgr<>'FSC')  Then

   Begin
      FOtorPre.EdtCodMod.Text:=DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
      FOtorPre.dbeApeNom.Text:=DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString;
      FOtorPre.EdtLugPro.Text:=DM1.cdsAso.FieldByName('UPROID').AsString;;
      FOtorPre.edtUProceso.Text:=DM1.CrgDescrip('UPROID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('UPROID').AsString)),'APO102','UPRONOM');
      FOtorPre.EdtUPago.Text:=DM1.cdsAso.FieldByName('UPAGOID').AsString;
      xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
      FOtorPre.edtDesPago.Text:=DM1.CrgDescrip(xCondicion,'APO103','UPAGONOM');;
      FOtorPre.EdtCodUse.Text:=DM1.cdsAso.FieldByName('USEID').AsString;
      xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND USEID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('USEID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
      FOtorPre.edtDesUse.Text:=DM1.CrgDescrip(xCondicion,'APO101','USENOM');
      FOtorPre.EdtTipAso.Text:=DM1.cdsAso.FieldByName('ASOTIPID').AsString;
      FOtorPre.edtSituacion.Text:=DM1.CrgDescrip('ASOTIPID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('ASOTIPID').AsString)),'APO107','ASOTIPDES');
      FOtorPre.dbeDNI.Text:=DM1.cdsAso.FieldByName('ASODNI').AsString;
      If FOtorPre.chkTodos.Checked Then
         FOtorPre.CrgPrestamos('T')
      Else
         FOtorPre.CrgPrestamos('P');
   End

Else If DM1.xSgr='FSC' then
   Begin
     fDeuFSC.EdtCodMod.Text:=DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
     fDeuFSC.dbeApeNom.Text:=DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString;
     fDeuFSC.EdtLugPro.Text:=DM1.cdsAso.FieldByName('UPROID').AsString;;
     fDeuFSC.edtUProceso.Text:=DM1.CrgDescrip('UPROID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('UPROID').AsString)),'APO102','UPRONOM');
     fDeuFSC.EdtUPago.Text:=DM1.cdsAso.FieldByName('UPAGOID').AsString;
     xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
     fDeuFSC.edtDesPago.Text:=DM1.CrgDescrip(xCondicion,'APO103','UPAGONOM');;
     fDeuFSC.EdtCodUse.Text:=DM1.cdsAso.FieldByName('USEID').AsString;
     xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND USEID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('USEID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
     fDeuFSC.edtDesUse.Text:=DM1.CrgDescrip(xCondicion,'APO101','USENOM');
     fDeuFSC.EdtTipAso.Text:=DM1.cdsAso.FieldByName('ASOTIPID').AsString;
     fDeuFSC.edtSituacion.Text:=DM1.CrgDescrip('ASOTIPID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('ASOTIPID').AsString)),'APO107','ASOTIPDES');
     fDeuFSC.dbeDNI.Text:=DM1.cdsAso.FieldByName('ASODNI').AsString;
   End
Else
   Begin
     { fCobAport.EdtCodMod.Text:=DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
      fCobAport.dbeApeNom.Text:=DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString;
      fCobAport.EdtTipAso.Text:=DM1.cdsAso.FieldByName('ASOTIPID').AsString;
      fCobAport.edtSituacion.Text:=DM1.CrgDescrip('ASOTIPID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('ASOTIPID').AsString)),'APO107','ASOTIPDES');
      fCobAport.dbeDNI.Text:=DM1.cdsAso.FieldByName('ASODNI').AsString; }
      fCobAport.EdtCodMod.Text:=DM1.cdsAso.FieldByName('ASOCODMOD').AsString;
      fCobAport.dbeApeNom.Text:=DM1.cdsAso.FieldByName('ASOAPENOMDNI').AsString;
      fCobAport.EdtLugPro.Text:=DM1.cdsAso.FieldByName('UPROID').AsString;;
      fCobAport.edtUProceso.Text:=DM1.CrgDescrip('UPROID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('UPROID').AsString)),'APO102','UPRONOM');
      fCobAport.EdtUPago.Text:=DM1.cdsAso.FieldByName('UPAGOID').AsString;
      xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
      fCobAport.edtDesPago.Text:=DM1.CrgDescrip(xCondicion,'APO103','UPAGONOM');;
      fCobAport.EdtCodUse.Text:=DM1.cdsAso.FieldByName('USEID').AsString;
      xCondicion:='UPROID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPROID').AsString))+' AND USEID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('USEID').AsString))+' AND UPAGOID='+QuotedStr(Trim(DM1.cdsAso.fieldbyname('UPAGOID').AsString));
      fCobAport.edtDesUse.Text:=DM1.CrgDescrip(xCondicion,'APO101','USENOM');
      fCobAport.EdtTipAso.Text:=DM1.cdsAso.FieldByName('ASOTIPID').AsString;
      fCobAport.edtSituacion.Text:=DM1.CrgDescrip('ASOTIPID='+QuotedStr(Trim(DM1.cdsAso.FieldByName('ASOTIPID').AsString)),'APO107','ASOTIPDES');
      fCobAport.dbeDNI.Text:=DM1.cdsAso.FieldByName('ASODNI').AsString;

   End;




end;


procedure TDM1.LimpiaDatos;
begin

end;

procedure TDM1.CargaCronograma(xAsoId, xCreDid: String);
var xCondicion,xSQL:String;
begin
  // Inicio: DPP_201208_CAJ
     //xSQL:='SELECT ASOID,CREDID,CREANO,CREMES,CREFVEN,CREFVENINI,CRECAPITAL,CREMTOINT,CREMTOFLAT,NVL(CREMTOCOB,0) AS CREMTOCOB,NVL(CREMTO,0) AS CREMTO,CRECUOTA,CREESTADO,CREESTID,CREAMORT,CREFLAT,FLAGVAR, '+
       xSQL:='SELECT ASOID,CREDID,CREANO,CREMES,CREFVEN,CREFVENINI,CRECAPITAL,CREMTOINT,MONCOBDESGRAV,CREMTOFLAT,NVL(CREMTOCOB,0) AS CREMTOCOB,NVL(CREMTO,0) AS CREMTO,CRECUOTA,CREESTADO,CREESTID,CREAMORT,CREFLAT,MONPACDESGRAV,FLAGVAR, '+
  // Fin: DPP_201208_CAJ
           'CASE WHEN CREFVEN<>CREFVENINI THEN ''(*)'' ELSE NULL END AS REPRO FROM CRE302 WHERE ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' ORDER BY CREDID,CRECUOTA ';
     cdsCuotas.Close;
     cdsCuotas.DataRequest(xSQL);
     cdsCuotas.Open;
     TNumericField(cdsCuotas.fieldbyname('CRECAPITAL')).DisplayFormat:='###,###.#0';
     TNumericField(cdsCuotas.fieldbyname('CREMTOINT')).DisplayFormat:='###,###.#0';
     TNumericField(cdsCuotas.fieldbyname('CREMTOFLAT')).DisplayFormat:='###,###.#0';
  // Inicio: DPP_201208_CAJ
     TNumericField(cdsCuotas.fieldbyname('MONCOBDESGRAV')).DisplayFormat:='###,###.#0';
  // Fin: DPP_201208_CAJ
     TNumericField(cdsCuotas.fieldbyname('CREMTOCOB')).DisplayFormat:='###,###.#0';
     TNumericField(cdsCuotas.fieldbyname('CREMTO')).DisplayFormat:='###,###.#0';
     fCronoPag.EdtCodMod.Text:= DM1.cdsSolicitud.FieldByName('ASOCODMOD').AsString;
     fCronoPag.EdtFecPre.Text := DM1.cdsSolicitud.FieldByName('CREFOTORG').asString;
     fCronoPag.EdtFecDes.Text := DM1.cdsSolicitud.FieldByName('CREFDES').asString;
     fCronoPag.EdtMonto.Text  := FormatFloat('###,###.#0',DM1.cdsSolicitud.FieldByName('CREMTOOTOR').AsFloat);
     fCronoPag.EdtDesUse.Text := FOtorPre.EdtCodUse.Text+' - '+FOtorPre.EdtDesUse.Text;
     fCronoPag.EdtCreDid.Text := DM1.cdsSolicitud.FieldByName('CREDID').AsString;
     If DM1.cdsSolicitud.FieldByName('TMONID').AsString='N' Then fCronoPag.EdtMoneda.Text := 'S/.' Else fCronoPag.EdtMoneda.Text := 'US$';
     fCronoPag.EdtNumCuo.Text := DM1.cdsSolicitud.FieldByName('CRENUMCUO').AsString;
     fCronoPag.EdtNomGen.Text := FOtorPre.dbeApeNom.Text;
     xCondicion:='TIPCREID='+QuotedStr(Trim(DM1.cdsSolicitud.FieldByName('TIPCREID').AsString));
     fCronoPag .EdtDesTip.Text :=DM1.cdsSolicitud.FieldByName('TIPCREID').AsString+' - '+DM1.CrgDescrip(xCondicion,'CRE110','TIPCREDES');
     fCronoPag.lblEstado.Caption := DM1.cdsSolicitud.fieldbyname('CREESTADO').AsString;

end;

function TDM1.FechaSys: tDateTime;
var
   FormatoFecha: PChar;
begin
FormatoFecha:='dd/MM/yyyy';
SetLocaleInfo(LOCALE_SYSTEM_DEFAULT, LOCALE_SSHORTDATE,FormatoFecha);
cdsAux.Close;
cdsAux.DataRequest('SELECT TO_CHAR(SYSDATE,''dd/mm/yyyy'') AS FECHA FROM DUAL');
cdsAux.Open;
If cdsAux.RecordCount > 0 Then
    Result:=FechasOutPut(cdsAux.fieldbyname('FECHA').AsDateTime)
Else
    Result:=FechasOutPut(Date);
cdsAux.Close;
end;

function TDM1.FechasOutPut(xFInput: tDateTime): tDateTime;
begin
   Result:=StrToDate(Copy(DateToStr(xFInput),1,10));
end;

function TDM1.CalSalPag(xAsoid, xCreDid, xFecCalCulo, xCrecuota, xCnd, xFrmPag: String):Currency;
Var xfVenc,xSql,xOfiDes,xEstado:String;
    xSaldo:Currency ;
begin
     cdsEjecuta.Close;

     If xCnd='0' Then
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CREFLAT,NVL(FLAGVAR,''N'') FLAGVAR,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND CRECUOTA='+xCreCuota+' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA')
     Else If xCnd='1' Then
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CREFLAT,NVL(FLAGVAR,''N'') FLAGVAR,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND CRECUOTA>='+xCreCuota+' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA')
     Else
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CREFLAT,NVL(FLAGVAR,''N'') FLAGVAR,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND FLAGVAR=''S'' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA');
     cdsEjecuta.Open;
     cdsEjecuta.First;
     xSaldo:=0;
     While Not cdsEjecuta.Eof do
     Begin
        xfVenc:= Trim(cdsEjecuta.fieldbyname('CREANO').AsString + cdsEjecuta.fieldbyname('CREMES').AsString); xEstado:=cdsEjecuta.fieldbyname('CREESTID').AsString;
        If (xfVenc > xFecCalCulo) And (cdsEjecuta.fieldbyname('CREFVEN').AsString =cdsEjecuta.fieldbyname('CREFVENINI').AsString ) Then
           Begin
             If  xCnd='0' Then
                 xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREMTO').AsCurrency - cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency)

             Else
                If cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency > 0 Then
                   xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREAMORT').AsCurrency + cdsEjecuta.fieldbyname('CREFLAT').AsCurrency)-cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency
                Else

                BEGIN
                   IF cdsEjecuta.fieldbyname('FLAGVAR').AsString='S' THEN
                     xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREMTO').AsCurrency - cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency)
                   ELSE
                     xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREAMORT').AsCurrency + cdsEjecuta.fieldbyname('CREFLAT').AsCurrency);
                END

           End
        Else
            Begin
                xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREMTO').AsCurrency - cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency);
            End;
     cdsEjecuta.Next;
     End;
     cdsEjecuta.Close;
     Result:=xSaldo;

end;


function TDM1.CrgArea(xUsuario: String): String;
begin
cdsUser.Close;
cdsUser.DataRequest('SELECT USERID,USERNOM,AREA,ORIGEN,NIVEL FROM USERTABLE WHERE USERID='+QuotedStr(Trim(xUsuario)));
cdsUser.Open;
If cdsUser.RecordCount=1 Then
   Result:=cdsUser.fieldByname('AREA').AsString+cdsUser.fieldByname('ORIGEN').AsString+cdsUser.fieldByname('NIVEL').AsString
Else
   Result:='';
cdsUser.Close
end;

function TDM1.Valores(Texto: String): Currency;
var xMont,xValor:String;
    I:Integer;
begin
   For I := 1 To Length(Trim(Texto)) Do
   Begin
       xMont:=Copy(Texto,I,1);
       If xMont <> ',' Then
          xValor := Trim(xValor)+Trim(xMont);
   End;
   Result:=StrToFloat(xValor);
end;

procedure TDM1.AplicaSaldoPre(xAsoId, xCreDid: String);
var xSaldoAct:Currency;
begin
xSaldoAct:= DM1.SaldoActual(xAsoId,xCreDid,'0');
DM1.cdsQry3.Close;
DM1.cdsQry3.DataRequest('SELECT ASOID,CREDID,CREESTID,CREESTADO,CRESDOACT FROM CRE301 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' And CREESTID IN (''02'',''21'',''31'') ');
DM1.cdsQry3.Open;
If  xSaldoAct > 0 Then
   Begin
     cdsQry3.Edit;
     cdsQry3.fieldbyname('CRESDOACT').AsFloat := xSaldoAct ;
     cdsQry3.fieldbyname('CREESTID').AsString :='02';
     cdsQry3.fieldbyname('CREESTADO').AsString:='POR COBRAR';
     cdsQry3.ApplyUpdates(0);
   End
Else
   Begin
     cdsQry3.Edit;
     cdsQry3.fieldbyname('CREESTID').AsString :='21';
     cdsQry3.fieldbyname('CREESTADO').AsString:='CANCELADO';
     cdsQry3.fieldbyname('CRESDOACT').AsFloat := xSaldoAct ;
     cdsQry3.ApplyUpdates(0);
    End;
DM1.cdsQry3.Close;
DM1.CrgDatos;
end;

function TDM1.SaldoActual(xAsoId, xCreDid, xTip: String): Currency;
var xSaldo:Currency;
begin
     xSaldo:=0;
     cdsMovCre.Close;
     If xTip='0' Then
        cdsMovCre.DataRequest('SELECT ASOID,CREDID,CREMTOCOB,CREMTO FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' And CREESTID IN (''02'',''11'',''27'',''14'',''31'')')
     Else
        cdsMovCre.DataRequest('SELECT ASOID,CREDID,CREMTOCOB,CREMTO FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' And CREESTID IN (''02'',''11'',''27'',''31'') ');

     cdsMovCre.Open;
     If cdsMovCre.RecordCount > 0 Then
        Begin
          cdsMovCre.First;
          While Not cdsMovCre.Eof do
          Begin
            xSaldo := xSaldo + (cdsMovCre.fieldbyname('CREMTO').AsFloat - cdsMovCre.fieldbyname('CREMTOCOB').AsFloat);
            cdsMovCre.Next;
          End;
        End;
     Result:=xSaldo;
     cdsMovCre.Close;
end;



procedure TDM1.ActSaldoPrest(xAsoId: String);
var xCreDid:String;
    xSaldoActual:Currency;
begin
     cdsQry5.Close;
     cdsQry5.DataRequest('SELECT ASOID,CREDID,CRESDOACT,CREESTID,CREESTADO FROM CRE301 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREESTID IN (''02'',''21'',''31'')');
     cdsQry5.Open;
     cdsQry5.First;
     xSaldoActual:=0;
     While Not cdsQry5.Eof do
     Begin
        xCreDid:=cdsQry5.fieldbyname('CREDID').AsString;
        xSaldoActual:=SaldoActual(xAsoId, xCreDid,'0');
        If  xSaldoActual > 0 Then
           Begin
             cdsQry5.Edit;  cdsQry5.fieldbyname('CRESDOACT').AsFloat := xSaldoActual ;   cdsQry5.fieldbyname('CREESTID').AsString :='02';    cdsQry5.fieldbyname('CREESTADO').AsString:='POR COBRAR';
           End
        Else
           Begin
              cdsQry5.Edit;  cdsQry5.fieldbyname('CREESTID').AsString :='21';  cdsQry5.fieldbyname('CREESTADO').AsString:='CANCELADO';  cdsQry5.fieldbyname('CRESDOACT').AsFloat := xSaldoActual ;
           End;
        xSaldoActual:=0;
        cdsQry5.Next;
     End;
     cdsQry5.ApplyUpdates(0);
     cdsQry5.Close;
end;

function TDM1.xIntToLletras(Numero: Integer; Dec: Real): String;
  function xxIntToLletras(Valor:LongInt):String;
  const
   aUnidad : array[1..15] of string =
     ('UN','DOS','TRES','CUATRO','CINCO','SEIS',
      'SIETE','OCHO','NUEVE','DIEZ','ONCE','DOCE',
      'TRECE','CATORCE','QUINCE');
   aCentena: array[1..9]  of string =
     ('CIENTO','DOSCIENTOS','TRESCIENTOS',
      'CUATROCIENTOS','QUINIENTOS','SEISCIENTOS',
      'SETECIENTOS','OCHOCIENTOS','NOVECIENTOS');
   aDecena : array[1..9]  of string =
    ('DIECI','VEINTI','TREINTA','CUARENTA','CINCUENTA',
     'SESENTA','SETENTA','OCHENTA','NOVENTA');
  var
   Centena, Decena, Unidad, Doble: LongInt;
   Linea: String;
  begin
   if valor=100 then Linea:=' CIEN '
   else begin
     Linea:='';
     Centena := Valor div 100;
     Doble   := Valor - (Centena*100);
     Decena  := (Valor div 10) - (Centena*10);
     Unidad  := Valor - (Decena*10) - (Centena*100);

     if Centena>0 then Linea := Linea + Acentena[centena]+' ';

     if Doble>0 then begin
       if Doble=20 then Linea := Linea +' VEINTE '
         else begin
          if doble<16 then Linea := Linea + aUnidad[Doble]
            else begin
                 Linea := Linea +' '+ Adecena[Decena];
                 if (Decena>2) and (Unidad<>0) then Linea := Linea+' Y ';
                 if Unidad>0 then Linea := Linea + aUnidad[Unidad];
            end;
         end;
     end;
   end;
   Result := Linea;
  end;


//----Inicio---///
var
   Millones,Miles,Unidades: LongInt;
   Linea : String;
   xnum,xdec:Real;


begin
  {Inicializamos el string que contendrá las letras según el valor
  numérico}

  xnum:=Int(Numero);
  xdec:= (dec-xnum)*100;

  if numero=0 then Linea := 'CERO'
  else if numero<0 then Linea := 'MENOS '
       else if numero=1 then
            begin
              Linea := 'UN';
              xIntToLletras := Linea;
              exit
            end
            else if numero>1 then Linea := '';

  {Determinamos el Nº de millones, miles y unidades de numero en
  positivo}
  Numero   := Abs(Numero);
  Millones := numero div 1000000;
  Miles     := (numero - (Millones*1000000)) div 1000;
  Unidades  := numero - ((Millones*1000000)+(Miles*1000));

  {Vamos poniendo en el string las cadenas de los números(llamando
  a subfuncion)}
  if Millones=1 then Linea:= Linea + ' UN MILLON '
  else if Millones>1 then Linea := Linea + xxIntToLletras(Millones)
                                   + ' MILLONES ';

  if Miles =1 then Linea:= Linea + ' MIL '
  else if Miles>1 then Linea := Linea + xxIntToLletras(Miles)+
                                ' MIL ';

// Inicio HPC_201901_CAJ                 : Recibo de Ingresos en formato Laser
  if Unidades >0 then Linea := Linea + xxIntToLletras(Unidades);
   xIntToLletras := Linea+' y '+ Format( '%.2d',[round(xdec)])+ '/100 Soles';
// Fin  HPC_201901_CAJ                 : Recibo de Ingresos en formato Laser

end;


function TDM1.DesMes(xMes: Integer; xAbr: Char): String;
Const
    NomMes: Array [1..12] of String = ('ENERO','FEBRERO','MARZO','ABRIL','MAYO','JUNIO','JULIO','AGOSTO','SETIEMBRE','OCTUBRE','NOVIEMBRE','DICIEMBRE');
begin
  If xAbr='S' Then
     Result:=Copy(NomMes[xMes],1,3)
  Else Result:=NomMes[xMes];
end;

function TDM1.StrSpace(wNumero: String; wLargo: Integer): string;
var
  i : integer;
  s, xTemp : string;
begin
  s := '';
  for i:=1 to wLargo do
  	s := s+' ';
  s := s+trim(wNumero);
  xTemp := copy(s,length(s)-(wLargo-1),wLargo);
	result := xTemp;
end;

procedure TDM1.CrgLisFrmPag;
var xSql,xOfiDes:String;
begin
    xArea:=Copy(CrgArea(DM1.wUsuario),1,3); xOfiDes:=Copy(CrgArea(DM1.wUsuario),4,2);
    xSQL:='SELECT * FROM COB101 WHERE FORPAGOID IN (''02'') Order By FORPAGOID';
    DM1.cdsFormaPago.Close;
    DM1.cdsFormaPago.DataRequest(xSQL);
    DM1.cdsFormaPago.Open;
end;


function TDM1.RecuperaDatos(xTabla, xCampo, xVariable,  xRecupera: String): String;
begin
  cdsQry2.Close;
  cdsQry2.DataRequest('Select * From '+xTabla+' WHERE '+xCampo+'='+ QuotedStr(Trim(xVariable)));
  cdsQry2.Open;
  If cdsQry2.RecordCount = 1 Then
     Result:=cdsQry2.fieldbyname(xRecupera).AsString
  Else
     Result:='';
     cdsQry2.Close;

end;

function TDM1.UltimoDia(xMes, xAno: Integer): String;
var xDia:String;
Const
   FinDia: Array [1..13] of String = ('31','28','31','30','31','30','31','31','30','31','30','31','29');
Begin
   If xAno Mod 4 = 0 Then
      Begin
         If xMes=2 Then
            xMes:=13;
      End ; Result:=FinDia[xMes];

end;

procedure TDM1.GnrCronograma(xAsoid, xCredId: String; xTas_Int, xTas_Flt, xMonOto: Real; xFec_Pre: tDateTime; xNumCuo: Integer);
var i,j:Integer;
    xMon_Cuo,cNumer,cDenom,sFlt_Pag,xSal_Pag:Real;
    xMon_Aux,xAmo_Pag,xInt_Pag,xGas_Pag,s,r:Real;
    sMon_Cuo,sAmo_Pag,sInt_Pag,sGas_Pag:Real;
    xFec_Ven:tDateTime;
    tMes,tAno,xMes,xAno:Integer;
    tDia,xDia,xPrdGra:String;

begin
xPrdGra:=Trim(DM1.RecuperaDatos('CRE110','TIPCREID',Copy(Trim(xCreDid),7,2),'PER_GRA'));
If xPrdGra>'0' Then
   Begin
      For j:= 1 to StrToInt(xPrdGra) Do
       Begin
         tDia:=Copy(DateToStr(xFec_Pre),1,2);
         tMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
         tAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
         If tMes > 12 Then
            Begin
              tMes := 1;
              tAno := tAno + 1 ;
            End;
            xFec_Pre:=StrToDate(tDia+'/'+Format('%.2d',[tMes])+'/'+ Trim(IntToStr(tAno)));
       End;

   End;

cdsCambios.Close;
cdsCambios.DataRequest('SELECT ASOID,ASOCODMOD,ASOCODPAGO,TIPCREID,TMONID,CREANO,'           +
                               'CREMES,CRESALDO,CRECUOTA,CREMTO,CREAMORT,CREINTERES,CREFLAT,'        +
                               'CREFVEN,USEID,UPROID,UPAGOID,BANCOID,CCBCOID,USUARIO,FREG,'          +
                               'FORPAGOID,ASOAPENOM,CREDID,CRETCALID,TIPDESEID,TMONABR,CRETCALABR,'  +
                               'TIPDESABR,LISTAABR,CIAID,CREESTID,CREESTADO,LISTAID,ASOCODAUX,'      +
                               'CIUDID,AREAID,CRECAPCRON,CRECAPITAL,CREMTOINT,CREMTOFLAT,CREMTOCOB ' +
                               'FROM CRE302 WHERE ASOID='+QuotedStr(Trim(xAsoId)));
cdsCambios.Open;
cdsCambios.Edit;


cdsCredito.Close;
cdsCredito.DataRequest('SELECT ASOCODMOD,ASOCODAUX,ASOCODPAGO,TIPCREID,USEID,UPROID,  '  +
                               'UPAGOID,BANCOID,USUARIO,FREG,FORPAGOID,ASOAPENOM,             '  +
                               'CREDID,CRETCALID,TMONABR,CRETCALABR,                '  +
                               'LISTAABR,CIAID,LISTAID,CIUDID FROM CRE301                     '  +
                               'WHERE ASOID='+QuotedStr(Trim(xAsoId))+' AND CREDID='+ QuotedStr(Trim(xCredId))) ;
cdsCredito.Open;
If xTas_Int <> 0 Then
   Begin
     xTas_Int:= StrToFloat(FloatToStrF(xTas_Int/100,ffFixed,15,4));
     xTas_Flt:= StrToFloat(FloatToStrF(xTas_Flt/100,ffFixed,15,4));
     cNumer  := xTas_Int * Power((1+xTas_Int),xNumCuo);
     cDenom  := Power((1+xTas_Int),xNumCuo)-1 ;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMonOto * (cNumer/cDenom),ffFixed,15,2));
     sFlt_Pag:= StrToFloat(FloatToStrF(xMonOto * xTas_Flt / xNumCuo,ffFixed,15,2)) ;
   End
Else
   Begin
     xMon_Cuo:=xMonOto / xNumCuo;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMon_Cuo,ffFixed,15,2));
   End;
xMon_Aux:=xMonOto ; xSal_Pag:= xMonOto;
sMon_Cuo:=0 ; sAmo_Pag:=0 ; sInt_Pag:=0 ; sGas_Pag:=0; s:=0 ;r :=0;
For i:= 1 to xNumCuo  Do
   Begin
      xInt_Pag:=StrToFloat(FloatToStrF(xMonOto * xTas_Int,ffFixed,15,2));
      xAmo_Pag:=xMon_Cuo-xInt_Pag;
      xMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
      xAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
      If xMes > 12 Then
         Begin
           xMes := 1;
           xAno := xAno + 1 ;
         End;
      xDia:=UltimoDia(xMes,xAno);
      xFec_Ven := StrToDate(xDia+'/'+Format('%.2d',[xMes])+'/'+ Trim(IntToStr(xAno)));
      sAmo_Pag := sAmo_Pag + xAmo_Pag ;
      sInt_Pag := sInt_Pag + xInt_Pag ;
      sMon_Cuo := sMon_Cuo + xMon_Cuo ;
      If i = xNumCuo Then
         Begin
            If sAmo_Pag > xMon_Aux Then
               s := sAmo_Pag - xMon_Aux ;
            If sInt_Pag > ( sMon_Cuo - xMon_Aux ) Then
               r := sInt_Pag - ( sMon_Cuo - xMon_Aux ) ;
         End;
      cdsCambios.Insert;
      cdsCambios.FieldByName('ASOID').AsString   := xAsoid;
      cdsCambios.FieldByName('ASOCODMOD').AsString := cdsCredito.FieldByName('ASOCODMOD').AsString;
      cdsCambios.FieldByName('ASOCODAUX').AsString := cdsCredito.FieldByName('ASOCODAUX').AsString;
      cdsCambios.FieldByName('TIPCREID').AsString := cdsCredito.FieldByName('TIPCREID').AsString;
      cdsCambios.FieldByName('TMONID').AsString := 'N';
      cdsCambios.FieldByName('TMONABR').AsString := 'S/.';
      cdsCambios.FieldByName('CRECUOTA').AsInteger   := i;
      cdsCambios.FieldByName('CREFVEN').AsDateTime := xFec_Ven;
      cdsCambios.FieldByName('CREAMORT').AsFloat     := xAmo_Pag-s+r;
      cdsCambios.FieldByName('CREINTERES').AsFloat   := xInt_Pag+s-r;
      cdsCambios.FieldByName('CREFLAT').AsFloat    := sFlt_Pag;
      cdsCambios.FieldByName('CREMTO').AsFloat     := xMon_Cuo + sFlt_Pag;
      cdsCambios.FieldByName('CRECAPCRON').AsFloat     := xSal_Pag;
      cdsCambios.FieldByName('AREAID').AsString    := DM1.xArea;
      cdsCambios.FieldByName('CRESALDO').AsFloat     := xMon_Cuo + sFlt_Pag;
      cdsCambios.FieldByName('CREMES').AsString  := Copy(DateToStr(xFec_Ven),4,2);
      cdsCambios.FieldByName('CREANO').AsString  := Copy(DateToStr(xFec_Ven),7,4);
      cdsCambios.FieldByName('USEID').AsString := cdsCredito.FieldByName('USEID').AsString;
      cdsCambios.FieldByName('UPROID').AsString := cdsCredito.FieldByName('UPROID').AsString;
      cdsCambios.FieldByName('UPAGOID').AsString := cdsCredito.FieldByName('UPAGOID').AsString;
      cdsCambios.FieldByName('ASOAPENOM').AsString := cdsCredito.FieldByName('ASOAPENOM').AsString;
      cdsCambios.FieldByName('CREDID').AsString := cdsCredito.FieldByName('CREDID').AsString;
      cdsCambios.FieldByName('FORPAGOID').AsString := cdsCredito.FieldByName('FORPAGOID').AsString;
      If cdsCredito.FieldByName('FORPAGOID').AsString='18' Then
          cdsCambios.FieldByName('BANCOID').AsString :='04';
      cdsCambios.FieldByName('CREESTID').AsString :='02';
      cdsCambios.FieldByName('CREESTADO').AsString :='POR COBRAR';
      cdsCambios.FieldByName('CRECAPITAL').AsFloat := 0.00;
      cdsCambios.FieldByName('CREMTOINT').AsFloat := 0.00;
      cdsCambios.FieldByName('CREMTOFLAT').AsFloat := 0.00;
      cdsCambios.FieldByName('CREMTOCOB').AsFloat := 0.00;
      xSal_Pag:= xMonOto - xAmo_Pag;
      xMonOto  := xSal_Pag; xFec_Pre:= xFec_ven;
   end;
   cdsCambios.ApplyUpdates(0);
   cdsCambios.Close;
   cdsCredito.Close;

end;

function TDM1.CalculaCuota(xTas_Int, xTas_Flt, xMonOto: Real;  xNumCuo: Integer): Currency;
var xMon_Cuo,sFlt_Pag,cNumer,cDenom:Real;
begin
sFlt_Pag:=0;
If xTas_Int <> 0 Then
   Begin
     xTas_Int:= StrToFloat(FloatToStrF(xTas_Int/100,ffFixed,15,4));
     xTas_Flt:= StrToFloat(FloatToStrF(xTas_Flt/100,ffFixed,15,4));
     cNumer  := xTas_Int * Power((1+xTas_Int),xNumCuo);
     cDenom  := Power((1+xTas_Int),xNumCuo)-1 ;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMonOto * (cNumer/cDenom),ffFixed,15,2));
     sFlt_Pag:= StrToFloat(FloatToStrF(xMonOto * xTas_Flt / xNumCuo,ffFixed,15,2)) ;
   End
Else
   Begin
     xMon_Cuo:=xMonOto / xNumCuo;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMon_Cuo,ffFixed,15,2));
   End;
   Result:= xMon_Cuo+sFlt_Pag;

end;

function TDM1.IniFinCrono(xFec_Pre: tDateTime; xNum_Cuo: Integer; xPrdGra,  xTipPre: String): String;
var
    i,j:Integer;
    xPeriodo,xDia,tDia:String;
    xFecIni,xFecFin,xFec_Ven:tDateTime;
    tMes,tAno,xMes,xAno:Integer;

begin
    If xPrdGra='S' Then
       Begin
         xPeriodo:=Trim(DM1.RecuperaDatos('CRE110','TIPCREID',Trim(xTipPre),'PER_GRA'));
         If xPeriodo>'0' Then
         Begin
           For j:= 1 to StrToInt(xPeriodo) Do
           Begin
              tDia:=Copy(DateToStr(xFec_Pre),1,2);
              tMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
              tAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
              If tMes > 12 Then
                 Begin
                  tMes := 1;
                  tAno := tAno + 1 ;
                 End;
             xFec_Pre:=StrToDate(tDia+'/'+Format('%.2d',[tMes])+'/'+ Trim(IntToStr(tAno)));
           End;
         End;
       End;

    For i:= 1 to xNum_Cuo Do
    Begin
      xMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
      xAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
      If xMes > 12 Then
         Begin
           xMes := 1;
           xAno := xAno + 1 ;
         End;
      xDia:=DM1.UltimoDia(xMes,xAno);
      xFec_Ven := StrToDate(xDia+'/'+Format('%.2d',[xMes])+'/'+ Trim(IntToStr(xAno)));
      If i=1 Then  xFecIni:=xFec_Ven;
      If i=xNum_Cuo Then xFecFin:=xFec_Ven;

       xFec_Pre:=xFec_Ven;
    End;
    Result:= Copy(DateToStr(xFecIni),7,4)+Copy(DateToStr(xFecIni),4,2)+Copy(DateToStr(xFecIni),1,2)+Copy(DateToStr(xFecFin),7,4)+Copy(DateToStr(xFecFin),4,2)+Copy(DateToStr(xFecFin),1,2) ;

end;

function TDM1.CalSalPag_AR(xAsoid, xCreDid, xFecCalCulo, xCreCuota, xCnd,  xFrmPag: String): Currency;
Var xfVenc,xSql,xOfiDes,xEstado:String;
    xSaldo:Currency ;
begin
     cdsEjecuta.Close;
     If xCnd='0' Then
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CRECAPITAL,CREFLAT,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND CRECUOTA='+xCreCuota+' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA')
     Else If xCnd='1' Then
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CRECAPITAL,CREFLAT,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND CRECUOTA>='+xCreCuota+' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA')
     Else
        cdsEjecuta.DataRequest('SELECT TIPCREID,CREANO,CREMES,CREMTOCOB,CREFVEN,CREFVENINI,CREMTO,CREAMORT,CRECAPITAL,CREFLAT,FLAGVAR,CREESTID FROM CRE302 Where ASOID ='+QuotedStr(Trim(xAsoId))+' And CREDID='+QuotedStr(Trim(xCreDid))+' AND FLAGVAR=''S'' AND CREESTID IN (''02'',''11'',''27'',''31'') Order By CREDID,CRECUOTA');

     cdsEjecuta.Open;
     cdsEjecuta.First;
     xSaldo:=0;
     While Not cdsEjecuta.Eof do
     Begin
        xfVenc:= Trim(cdsEjecuta.fieldbyname('CREANO').AsString + cdsEjecuta.fieldbyname('CREMES').AsString); xEstado:=cdsEjecuta.fieldbyname('CREESTID').AsString;
        If (xfVenc > xFecCalCulo) And (cdsEjecuta.fieldbyname('CREFVEN').AsString=cdsEjecuta.fieldbyname('CREFVENINI').AsString) Then
           Begin
             If  xCnd='0' Then
                 xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREMTO').AsCurrency - cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency)

             Else
                If cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency > 0 Then
                   Begin
                      xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREAMORT').AsCurrency-cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency);
                      If xSaldo<0 Then xSaldo:=0 ;
                   End
                Else
                   xSaldo := xSaldo + cdsEjecuta.fieldbyname('CREAMORT').AsCurrency ;


           End
        Else
            Begin
                xSaldo := xSaldo + (cdsEjecuta.fieldbyname('CREMTO').AsCurrency - cdsEjecuta.fieldbyname('CREMTOCOB').AsCurrency);
            End;
     cdsEjecuta.Next;
     End;
     cdsEjecuta.Close;
     Result:=xSaldo;


end;


procedure TDM1.HojaExcel(Tit: string; TDs: TDataSource; TDb: TDBGrid);
var Lcid, C, CH, CH1, I, W, X, Y, TotHoja: Integer; Bk: TBookmarkStr;
    Tabla: Variant; L, A: OleVariant; HH: Extended;
begin
	if not TDs.DataSet.Active then Exit;
	if TDs.DataSet.RecordCount = 0 then Exit;

	Lcid:= GetUserDefaultLCID;
	C:= TDb.Columns.Count;
	CH:= 1;
	if TDs.DataSet.RecordCount > 15100 then
		begin
			HH:= TDs.DataSet.RecordCount / 15100;
			CH:= Trunc(HH);
			if Frac(HH) > 0 then CH:= CH + 1;
		end;

	ExcelApp.Visible[Lcid]:= True;
	ExcelApp.Caption:= 'Consultas en EXCEL';
	ExcelBook.ConnectTo(ExcelApp.Workbooks.Add(1, Lcid));
	if CH > 1 then
		begin
			ExcelBook.Worksheets.Add(NULL, NULL, (CH - 1), NULL, Lcid);
			for I:= 1 to CH do
				begin
					WS.ConnectTo(ExcelBook.Worksheets[I] as _Worksheet);
					WS.Name:= Tit + '_' + IntToStr(I);
				end;
		end;

	WS.ConnectTo(ExcelBook.Worksheets[1] as _Worksheet);
	WS.Activate(Lcid);
	if CH = 1 then WS.Name:= Tit;
	ExcelApp.ScreenUpdating[Lcid]:= False;
	for X:= 1 to CH do
		begin
			WS.ConnectTo(ExcelBook.Worksheets[X] as _Worksheet);
			WS.Activate(Lcid);
			for I:= 0 to (C - 1) do
				begin
					L:= WS.Cells.Item[1, I + 1];
					WS.Range[L, L].Value2:= TDb.Columns[I].Title.Caption;
				end;
		end;

	WS.ConnectTo(ExcelBook.Worksheets[1] as _Worksheet);
	WS.Activate(Lcid);

	CH1:= 1;
	W:= 2;
	I:= 1;
	Y:= 1;
	TotHoja:= 0;
	TDs.DataSet.DisableControls;
	Bk:= TDs.DataSet.Bookmark;

	Tabla:= VarArrayCreate([1, 5000, 0, C], varVariant);
	TDs.DataSet.First;
	while not TDs.DataSet.Eof do
		begin
			for X:= 0 to (C - 1) do Tabla[Y, X]:= TDs.DataSet.Fields[X].AsString;
			if Y = 5000 then
				begin
					L:= 'A' + IntToStr(W);
					WS.Range[L, WS.Cells.Item[I + 1, C]].Value2:= Tabla;
					try
						Tabla:= Unassigned;
					finally
						Tabla:= VarArrayCreate([1, 5000, 0, C], varVariant);
					end;

					Y:= 0;
					W:= I + 2;
				end;
			Inc(Y, 1);
			Inc(I, 1);
			Inc(TotHoja, 1);
			if TotHoja = 15100 then
				begin
					L:= 'A' + IntToStr(W);
					WS.Range[L, WS.Cells.Item[I, C]].Value2:= Tabla;

					try
						Tabla:= Unassigned;
					finally
						Tabla:= VarArrayCreate([1, 5000, 0, C], varVariant);
					end;

					CH1:= CH1 + 1;
					WS.ConnectTo(ExcelBook.Worksheets[CH1] as _Worksheet);
					WS.Activate(Lcid);

					Y:= 1;
					W:= 2;
					I:= 1;
					TotHoja:= 0;
				end;
			Application.ProcessMessages;
			TDs.DataSet.Next;
		end;
	CH1:= I;
	try
	   WS.Range['A' + IntToStr(W), WS.Cells.Item[CH1, C]].Value2:= Tabla;
	finally
		Tabla:= Unassigned;
	end;

	for X:= 1 to CH do
		begin
			WS.ConnectTo(ExcelBook.Worksheets[X] as _Worksheet);
			WS.Activate(Lcid);

			SetLength(FormatCel, C + 1);
			FormatosCeldas(C,TDs);
			for I:= 1 to C do
				begin
					L:= WS.Cells.Item[1, I];
					WS.Range[L, L].EntireColumn.NumberFormat:= FormatCel[I];
				end;

			for I:= 0 to (C - 1) do
				begin
					L:= WS.Cells.Item[1, I + 1];
					Y:= TDs.DataSet.Fields[I].DisplayWidth;
					if Length(TDb.Columns[I].Title.Caption) > Y then
						Y:= Length(TDb.Columns[I].Title.Caption);
					  WS.Range[L, L].EntireColumn.ColumnWidth:= Y + 2;
					if TDb.Columns[I].Alignment = taLeftJustify then A:= 2;
					if TDb.Columns[I].Alignment = taCenter then A:= 3;
					if TDb.Columns[I].Alignment = taRightJustify then A:= 4;
					WS.Range[L, L].EntireColumn.HorizontalAlignment:= A;
				end;

			L:= WS.Cells.Item[1, C];
			WS.Range['A1', L].HorizontalAlignment:= 3;
			WS.Range['A1', L].Interior.Color:= clMaroon;
			WS.Range['A1', L].Font.Color:= clWhite;
			WS.Range['A1', L].Font.Bold:= True;

			if CH = 1 then W:= TDs.DataSet.RecordCount + 1
			else if (CH > 1) and (X < CH) then W:= 15101
			else if (CH > 1) and (X = CH) then W:= CH1;

			WS.PageSetup.PrintGridlines:= True;
			WS.PageSetup.PrintTitleRows:= '1:1';

			WS.DefaultInterface.Set_DisplayAutomaticPageBreaks(Lcid, True);
		end;

	WS.ConnectTo(ExcelBook.Worksheets[1] as _Worksheet);
	WS.Activate(Lcid);

	ExcelApp.ScreenUpdating[Lcid]:= True;

	TDs.DataSet.EnableControls;
	TDs.DataSet.Bookmark:= Bk;
end;

procedure TDM1.FormatosCeldas(N: Integer; TDs: TDataSource);
var I: Integer; F: TFieldDef;
begin
    for I:= 1 to N do
    Begin
          F := TDs.DataSet.FieldDefs.Items[I-1];
          Case F.DataType of
               ftString: FormatCel[I]:= DM1.StrZero('0',Length(TDs.DataSet.Fields[I-1].AsString));
               ftDate: FormatCel[I]:= 'dd/mm/yyyy';
               ftDateTime: FormatCel[I]:= 'dd/mm/yyyy';
               ftTimeStamp: FormatCel[I]:= 'dd/mm/yyyy';
               ftUnknown: FormatCel[I]:= DM1.StrZero('0',Length(TDs.DataSet.Fields[I-1].AsString));
               ftFloat: FormatCel[I]:= '######.00';
          Else
               FormatCel[I]:= Null;
          End;
     End;

end;



function TDM1.CountReg(xSQL: String): Integer;
Var xCount:Integer;
begin
  cdsQry.Close;
  cdsQry.DataRequest(xSQL);
  cdsQry.Open;
  xCount:=cdsQry.RecordCount;
  cdsQry.Close;
  Result:=xCount;

end;

function TDM1.FormatoNumeros(xTexto: String): String;
begin
   Try
      Result:=FormatFloat('###,###.#0',DM1.Valores(xTexto));
   Except
   End;

end;

function TDM1.HoraSys: String;
begin
cdsEjecuta.Close;
cdsEjecuta.DataRequest('SELECT TO_CHAR(SYSDATE,''HH24:MI:SS'') AS HORA FROM DUAL');
cdsEjecuta.Open;
If cdsEjecuta.RecordCount > 0 Then
    Result:=cdsEjecuta.fieldbyname('HORA').AsString
Else
    Result:='';
    //TimeToStr(Time);

cdsEjecuta.Close;


end;

function TDM1.UsrConsulta(xUsuario: String): Boolean;
var xSQL:String;
begin
xSQL:='SELECT USERID,NIVEL FROM USERTABLE WHERE USERID='+QuotedStr(xUsuario)+' AND NIVEL=''99'' ' ;
DM1.cdsRepresentante.Close; DM1.cdsRepresentante.DataRequest(xSQL); DM1.cdsRepresentante.Open;
If DM1.cdsRepresentante.RecordCount>0 Then  Begin Result:=True; End Else  Begin  Result:=False;  End; DM1.cdsRepresentante.Close
end;

procedure TDM1.BloqReg(xUser, xAsoid, xModulo: String);
var xSQL:String;
begin
 If Length(Trim(DM1.CrgDescrip('USUARIO='+QuotedStr(Trim(xUser))+' AND ASOID='+QuotedStr(Trim(xAsoId))+' AND MODULOID='+QuotedStr(Trim(xModulo)) ,'CAJ_CON_ACC','ESTREG')))=0 Then
    Begin
        xSQL:='INSERT INTO CAJ_CON_ACC(USUARIO,ASOID,MODULOID,ESTREG,HREG) VALUES ('+QuotedStr(xUser)+','+QuotedStr(xAsoid)+','+QuotedStr(xModulo)+',''1'',SYSDATE)';
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End
 Else
    Begin
        xSQL:='UPDATE CAJ_CON_ACC SET ESTREG=''1'',HREG=SYSDATE WHERE USUARIO='+QuotedStr(xUser)+' AND ASOID='+QuotedStr(xAsoid)+' AND MODULOID='+QuotedStr(xModulo);
        DM1.DCOM1.AppServer.EjecutaSql(xSQL);
    End;

end;

procedure TDM1.BorraFotos;
var search: TSearchRec;
    nFiles: integer;
begin
     nFiles:=FindFirst('C:\SOLEXES\*.JPG', faAnyFile,  search );
     while nFiles=0 do
     begin
          SysUtils.DeleteFile('C:\SOLEXES\'+ Search.Name);
          nFiles:=FindNext( Search );
     end;
     FindClose(Search);


end;

function TDM1.CalculaEdad(FechaNacimiento: string): integer;
var
  iTemp,iTemp2,Nada:word;
  xFecha,yFecha:TDate;
begin
    yFecha:=DM1.FechaSys;
    xFecha:=StrToDate(FechaNacimiento);
    DecodeDate(yFecha,itemp,Nada,Nada);
    DecodeDate(xFecha,itemp2,Nada,Nada);
     if FormatDateTime('mmdd',yFecha) <
        FormatDateTime('mmdd',xFecha) then Result:=iTemp-iTemp2-1
                                     else Result:=iTemp-iTemp2;


end;
      {
procedure TDM1.CargaDatosReniec(xDNI: String);
var xSQL:String;
begin
    JpgFoto := nil; StreamFoto := nil; JpgFirma := nil; StreamFirma := nil;
    xSQL:='SELECT DNI, NUMLIB, APEPAT, APEMAT, NOMBRE, OTRDOC, LUGNAC, NOMPAD, NOMMAD, FECNAC, '+
          'ESTATURA, SEXO, ESTCIV, GRAINS, LUGDOM, RESTRICCIONES, FECINS, STAVOT, FECEMIDOC, '+
          'DIRECCION, FOTO, FIRMA, USUACT, FECACT,FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI)+' AND '+
          'FECACT IN (SELECT MAX(FECACT) FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI)+' ) ';
    DM1.cdsQry4.Close;
    DM1.cdsQry4.DataRequest(xSQL);
    DM1.cdsQry4.Open;
    If DM1.cdsQry4.RecordCount = 1 Then
       Begin
          DM1.CargaImagenes;
          If xMstRn='Sol' Then
             Begin
               // fMstCre.ImagAso.Picture.Assign(DM1.JpgFoto);
               // fMstCre.ImaFirma.Picture.Assign(DM1.JpgFirma);
             End
          Else If xMstRn='Cuo' Then
             Begin
                fOtorPre.ImagAso.Picture.Assign(DM1.JpgFoto);
                fOtorPre.ImaFirma.Picture.Assign(DM1.JpgFirma);
             End
          Else If xMstRn='Apo' Then
             Begin
               fCobAport.ImagAso.Picture.Assign(DM1.JpgFoto);
               fCobAport.ImaFirma.Picture.Assign(DM1.JpgFirma);
             End
          Else If xMstRn='Efe' Then
             Begin
                fPagEfe.ImagAso.Picture.Assign(DM1.JpgFoto);
                fPagEfe.ImaFirma.Picture.Assign(DM1.JpgFirma);
             End
          Else If xMstRn='Fsc' Then
             Begin
                fDeuFSC.ImagAso.Picture.Assign(DM1.JpgFoto);
                fDeuFSC.ImaFirma.Picture.Assign(DM1.JpgFirma);
             End
//INICIO CAJ_202201_HPC
          Else If xMstRn='Rei' Then
             Begin
                // fDeuFSC.ImaFirma.Picture.Assign(DM1.JpgFirma);

                 // FreimRecDes.ppShape3.Caption

             End
//FIN CAJ_202201_HPC
       End;
       DM1.cdsQry4.Close;

end;
}

procedure TDM1.CargaImagenes;
begin
  begin
    JpgFoto := nil; StreamFoto := nil; JpgFirma := nil; StreamFirma := nil;
    Try
        StreamFoto := TMemoryStream.Create;
        TBlobField(DM1.cdsQry4.FieldByName('FOTO')).SaveToStream(StreamFoto);
        StreamFirma := TMemoryStream.Create;
        TBlobField(DM1.cdsQry4.FieldByName('FIRMA')).SaveToStream(StreamFirma);

      If StreamFoto.Size > 0 then begin
        JpgFoto := TJpegImage.Create; StreamFoto.Position := 0; JpgFoto.LoadFromStream(StreamFoto);
      end else JpgFoto:=NIL;

      If StreamFirma.Size > 0 then begin
        JpgFirma := TJpegImage.Create;  StreamFirma.Position := 0; JpgFirma.LoadFromStream(StreamFirma);
      end else JpgFirma:=NIL;
    Except
        JpgFoto:=NIL; JpgFirma:=NIL;
    End;
  End;

end;

function TDM1.CerrarAtencion(xFecOpe, xOfiDes: String): Boolean;
var xSQL:String;
begin
  Result:=False;
  xSQL:='SELECT CREFOTORG,OFDESID,CIEOPE FROM CRE_APR_OPE WHERE CREFOTORG='+QuotedStr(xFecOpe)+' AND OFDESID='+QuotedStr(xOfiDes);
  DM1.cdsQry4.Close;
  DM1.cdsQry4.DataRequest(xSQL);
  DM1.cdsQry4.Open;
  If DM1.cdsQry4.RecordCount > 0 Then
     Begin
        If Length(Trim(DM1.cdsQry4.FieldByName('CIEOPE').AsString))>0 Then
           Begin
             Result:=True;
           End;
     End;
     DM1.cdsQry4.Open;

end;

function TDM1.Cuota_Renta(xAsoid, xTipPre: String): Integer;
var xSQL,xPeriodo,xCfc:String;
    xCuoRen:Integer;
begin
    Screen.Cursor:=crHourGlass;
    xSQL:='SELECT MAX(PERIODO) PERIODO FROM CFC000';
    DM1.cdsQry3.Close;  DM1.cdsQry3.DataRequest(xSQL); DM1.cdsQry3.Open;
    xPeriodo:=DM1.cdsQry3.FieldByName('PERIODO').AsString ; DM1.cdsQry3.Close;
    xSQL:='SELECT ASOID,CFC_F,PERIODO FROM CFC000 WHERE ASOID='+QuotedStr(xAsoId)+' AND PERIODO='+QuotedStr(xPeriodo);
    DM1.cdsQry3.Close;  DM1.cdsQry3.DataRequest(xSQL); DM1.cdsQry3.Open;
    If DM1.cdsQry3.RecordCount > 0 Then
       Begin
           xCfc:=DM1.cdsQry3.FieldByName('CFC_F').AsString;
       End
    Else
       Begin
           xCfc:='0';
       End;
    DM1.cdsQry3.Close;
    Case StrToInt(DM1.CrgDescrip('TIPCREID='+QuotedStr(xTipPre),'CRE110','IDAGP')) Of
         2:Result:= StrToInt(DM1.CrgDescrip('RESUMEID='+QuotedStr(Trim(xCfc)),'COB113','PORCUOVIV')); 12:Result:= StrToInt(DM1.CrgDescrip('RESUMEID='+QuotedStr(Trim(xCfc)),'COB113','PORCUOMIVIV'));
    Else
      If TipDes(xTipPre)='P' Then
         Result:= StrToInt(DM1.CrgDescrip('RESUMEID='+QuotedStr(Trim(xCfc)),'COB113','PORCUOREN'))
      Else
         Result:= StrToInt(DM1.CrgDescrip('RESUMEID='+QuotedStr(Trim(xCfc)),'COB113','PORCUOSER'));

    End;

    Screen.Cursor:=crDefault;

end;

function TDM1.CuotasDinVenc(xAsoId: String): Integer;
var xSQL,xPeriodo:String;
    xCount:Integer;
begin
   If DM1.CrgDescrip('TIPCREID='+QuotedStr(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId))+' AND IDEVAL='+QuotedStr(Trim(NroEval(xAsoId))),'EVAL_SAL_CRE_CAB','TIPCREID'))),'CRE110','IDAGP')='12' Then xPeriodo:='0000' Else
   xPeriodo:=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2);
   xSQL:='SELECT COUNT(*) CUOTAS FROM (SELECT NUMPRE||''-''||ANOPRE CREDITO,TIPPRE,TIPCREDES,ORIOTO,CRECUOTA,CREFVEN,ABONO,ASOID,CREDID FROM (SELECT SUBSTR(A.CREDID,11,7) AS NUMPRE,SUBSTR(A.CREDID,3,4) AS ANOPRE, '+
         'SUBSTR(A.CREDID,7,2) AS TIPPRE,B.TIPCREDES,SUBSTR(A.CREDID,1,2) AS ORIOTO, A.CRECUOTA,CREFVEN, '+
         'CASE WHEN CREANO||CREMES>'+QuotedStr(xPeriodo)+' THEN (NVL(CREAMORT,0)+NVL(CREFLAT,0))-NVL(CREMTOCOB,0) '+
         'ELSE NVL(CREMTO,0)-NVL(CREMTOCOB,0)  END AS ABONO, A.CREESTADO,B.TIP_DES,A.ASOID,A.CREDID FROM CRE302 A,CRE110 B,CRE301 C WHERE A.ASOID='+QuotedStr(xAsoId)+' AND '+
         'A.ASOID=C.ASOID AND A.CREDID=C.CREDID AND A.TIPCREID=B.TIPCREID AND B.TIP_DES=''P'' AND '+
         'A.CREESTID IN (''02'',''11'',''27'',''31'')  AND CREANO||CREMES<='+QuotedStr(xPeriodo)+' ORDER BY A.CREDID,A.CRECUOTA ))';
   DM1.cdsDpto.Close;
   DM1.cdsDpto.DataRequest(xSQL);
   DM1.cdsDpto.Open; Screen.Cursor:=crDefault;
   xCount:=0 + DM1.cdsDpto.FieldByName('CUOTAS').AsInteger;
   DM1.cdsDpto.Close;
   Result:=xCount;



end;

function TDM1.CuotasSerVenc(xAsoId: String): Integer;
var xSQL,xPeriodo:String;
    xCount:Integer;
begin
   If DM1.CrgDescrip('TIPCREID='+QuotedStr(Trim(DM1.CrgDescrip('ASOID='+QuotedStr(Trim(xAsoId))+' AND IDEVAL='+QuotedStr(Trim(NroEval(xAsoId))),'EVAL_SAL_CRE_CAB','TIPCREID'))),'CRE110','IDAGP')='12' Then xPeriodo:='0000' Else
   xPeriodo:=Copy(DateToStr(DM1.FechaSys),7,4)+Copy(DateToStr(DM1.FechaSys),4,2);
   xSQL:='SELECT COUNT(*) CUOTAS FROM (SELECT NUMPRE||''-''||ANOPRE CREDITO,TIPPRE,TIPCREDES,ORIOTO,CRECUOTA,CREFVEN,ABONO,ASOID,CREDID FROM (SELECT SUBSTR(A.CREDID,11,7) AS NUMPRE,SUBSTR(A.CREDID,3,4) AS ANOPRE, '+
         'SUBSTR(A.CREDID,7,2) AS TIPPRE,B.TIPCREDES,SUBSTR(A.CREDID,1,2) AS ORIOTO, A.CRECUOTA,CREFVEN, '+
         'CASE WHEN CREANO||CREMES>'+QuotedStr(xPeriodo)+' THEN (NVL(CREAMORT,0)+NVL(CREFLAT,0))-NVL(CREMTOCOB,0) '+
         'ELSE NVL(CREMTO,0)-NVL(CREMTOCOB,0)  END AS ABONO, A.CREESTADO,B.TIP_DES,A.ASOID,A.CREDID FROM CRE302 A,CRE110 B,CRE301 C WHERE A.ASOID='+QuotedStr(xAsoId)+' AND '+
         'A.ASOID=C.ASOID AND A.CREDID=C.CREDID AND A.TIPCREID=B.TIPCREID AND B.TIP_DES=''S'' AND '+
         'A.CREESTID IN (''02'',''11'',''27'',''31'')  AND CREANO||CREMES<='+QuotedStr(xPeriodo)+' ORDER BY A.CREDID,A.CRECUOTA ))';
   DM1.cdsDpto.Close;
   DM1.cdsDpto.DataRequest(xSQL);
   DM1.cdsDpto.Open; Screen.Cursor:=crDefault;
   xCount:=0 + DM1.cdsDpto.FieldByName('CUOTAS').AsInteger;
   DM1.cdsDpto.Close;
   Result:=xCount;


end;

function TDM1.Desencriptar(aStr: String; aKey: Word): String;
const
 astrCrip: array[0..9] of String=('0','1','2','3','4','5','6','7','8','9');
 astrDesenCrip: array[0..9] of String=('H','F','C','J','E','A','I','D','G','B');
var
   I,J: byte;
begin
     Result:='';
     for I := 1 to Length(aStr) do
        Begin
         for J := 0 to 9 do
           Begin
             If Trim(Copy(aStr,I,1))=astrDesenCrip[J] Then
                Begin
                  Result:=Result+astrCrip[J];
                End;
           End;
        End;

end;

function TDM1.Encriptar(aStr: String; aKey: Word): String;
const
 astrCrip: array[0..9] of String=('H','F','C','J','E','A','I','D','G','B');
var
   I: byte;
begin
    Result:='';
    for I := 1 to Length(aStr) do begin
       Result := Result+astrCrip[StrToInt(aStr[I])];
    end;

end;

function TDM1.ExistImagen(xAsoId, xTipo: String): Boolean;
var xSQL,xDNI:String;
    StreamImage: TMemoryStream;
    JpgImage: TJpegImage;
Begin
      xDNI:=DM1.CrgDescrip('ASOID='+QuotedStr(xAsoId),'APO201','ASODNI');
      If xTipo='Ft' Then
         xSQL:='SELECT DNI,FOTO IMAGEN FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI)
      Else If xTipo='Fr' Then
         xSQL:='SELECT DNI,FIRMA IMAGEN FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI);

      DM1.cdsQry.Close;  DM1.cdsQry.DataRequest(xSQL); DM1.cdsQry.Open;
      If DM1.cdsQry.RecordCount>0 Then
         Begin
            JpgImage    := nil;  StreamImage := nil;
            StreamImage := TMemoryStream.Create;
            TBlobField(DM1.cdsQry.FieldByName('IMAGEN')).SaveToStream(StreamImage);
            If StreamImage.Size > 0 Then
               Begin
                  Result:=True;
               End
            Else
               Begin
                  Result:=False;
               End;
               StreamImage.Free;  JpgImage.Free;
         End
      Else
         Begin
             Result:=False;
         End;
      DM1.cdsQry.Close;

end;

procedure TDM1.GnrCronograma_Tmp(xAsoid, xCredId: String; xTas_Int, xTas_Flt, xMonOto: Real; xFec_Pre: tDateTime; xNumCuo: Integer);
var i,j:Integer;
    xMon_Cuo,cNumer,cDenom,sFlt_Pag,xSal_Pag:Real;
    xMon_Aux,xAmo_Pag,xInt_Pag,xGas_Pag,s,r:Real;
    sMon_Cuo,sAmo_Pag,sInt_Pag,sGas_Pag:Real;
    xFec_Ven:tDateTime;
    tMes,tAno,xMes,xAno:Integer;
    tDia,xDia,xPrdGra:String;
begin
xPrdGra:=Trim(DM1.RecuperaDatos('CRE110','TIPCREID',Copy(Trim(xCreDid),7,2),'PER_GRA'));
If xPrdGra>'0' Then
   Begin
      For j:= 1 to StrToInt(xPrdGra) Do
       Begin
         tDia:=Copy(DateToStr(xFec_Pre),1,2);
         tMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
         tAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
         If tMes > 12 Then
            Begin
              tMes := 1;
              tAno := tAno + 1 ;
            End;
            xFec_Pre:=StrToDate(tDia+'/'+Format('%.2d',[tMes])+'/'+ Trim(IntToStr(tAno)));
       End;

   End;
If xTas_Int <> 0 Then
   Begin
     xTas_Int:= StrToFloat(FloatToStrF(xTas_Int/100,ffFixed,15,4));
     xTas_Flt:= StrToFloat(FloatToStrF(xTas_Flt/100,ffFixed,15,4));
     cNumer  := xTas_Int * Power((1+xTas_Int),xNumCuo);
     cDenom  := Power((1+xTas_Int),xNumCuo)-1 ;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMonOto * (cNumer/cDenom),ffFixed,15,2));
     sFlt_Pag:= StrToFloat(FloatToStrF(xMonOto * xTas_Flt / xNumCuo,ffFixed,15,2)) ;
   End
Else
   Begin
     xMon_Cuo:=xMonOto / xNumCuo;
     xMon_Cuo:= StrToFloat(FloatToStrF(xMon_Cuo,ffFixed,15,2));
   End;
xMon_Aux:=xMonOto ; xSal_Pag:= xMonOto;
sMon_Cuo:=0 ; sAmo_Pag:=0 ; sInt_Pag:=0 ; sGas_Pag:=0; s:=0 ;r :=0;
cdsCronograma.Close; cdsCronograma.Open;
TNumericField(cdsCronograma.fieldbyname('CREAMORT')).DisplayFormat:='###,##0.#0';
TNumericField(cdsCronograma.fieldbyname('CREINTERES')).DisplayFormat:='###,##0.#0';
TNumericField(cdsCronograma.fieldbyname('CREFLAT')).DisplayFormat:='###,##0.#0';
//TNumericField(cdsCronograma.fieldbyname('CRECUOTA')).DisplayFormat:='###,##0.#0';
cdsCronograma.EmptyDataSet;
For i:= 1 to xNumCuo  Do
   Begin
      xInt_Pag:=StrToFloat(FloatToStrF(xMonOto * xTas_Int,ffFixed,15,2));
      xAmo_Pag:=xMon_Cuo-xInt_Pag;
      xMes:=StrToInt(Copy(DateToStr(xFec_Pre),4,2)) + 1;
      xAno:=StrToInt(Copy(DateToStr(xFec_Pre),7,4));
      If xMes > 12 Then
         Begin
           xMes := 1;
           xAno := xAno + 1 ;
         End;
      xDia:=UltimoDia(xMes,xAno);
      xFec_Ven := StrToDate(xDia+'/'+Format('%.2d',[xMes])+'/'+ Trim(IntToStr(xAno)));
      sAmo_Pag := sAmo_Pag + xAmo_Pag ;
      sInt_Pag := sInt_Pag + xInt_Pag ;
      sMon_Cuo := sMon_Cuo + xMon_Cuo ;
      If i = xNumCuo Then
         Begin
            If sAmo_Pag > xMon_Aux Then
               s := sAmo_Pag - xMon_Aux ;
            If sInt_Pag > ( sMon_Cuo - xMon_Aux ) Then
               r := sInt_Pag - ( sMon_Cuo - xMon_Aux ) ;
         End;
      cdsCronograma.Append;
      cdsCronograma.FieldByName('CRECUOTA').AsInteger   := i;
      cdsCronograma.FieldByName('CREFVEN').AsDateTime := xFec_Ven;
      cdsCronograma.FieldByName('CREAMORT').AsFloat     := xAmo_Pag-s+r;
      cdsCronograma.FieldByName('CREINTERES').AsFloat   := xInt_Pag+s-r;
      cdsCronograma.FieldByName('CREFLAT').AsFloat    := sFlt_Pag;
      cdsCronograma.FieldByName('CREMTO').AsFloat     := xMon_Cuo + sFlt_Pag;
      xSal_Pag:= xMonOto - xAmo_Pag;
      xMonOto  := xSal_Pag; xFec_Pre:= xFec_ven;
   end;


end;

function TDM1.MesInteger(xFecha: String): Integer;
var xSQL:String;
begin
   Result:=0;
   xSQL:='SELECT TO_CHAR(ADD_MONTHS(TO_DATE(SYSDATE),-4),''MM'') MES FROM DUAL ';
   cdsQry.Close;
   cdsQry.DataRequest(xSQL);
   cdsQry.Open;
   If Length(Trim(cdsQry.FieldByName('MES').AsString))>0 Then Begin Result:=cdsQry.FieldByName('MES').AsInteger;  End;   cdsQry.Close;


end;

function TDM1.NivelUsr(xUsuario, xTrans: String): String;
var xSQL:String;
begin
 Case StrToInt(xTrans) Of
      0:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','CONSOL')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite CONSULTAR SOLICITUDES', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','CONSOL');
        End;
      1:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','GENSOL')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite GENERAR SOLICITUDES', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','GENSOL');
        End;
      2:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','RECSOL')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite RECHAZAR SOLICITUDES', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','RECSOL');
        End;
      3:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRSOL')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite PRE-APROBAR SOLICITUDES', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRSOL');
        End;
      4:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRREC')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite PRE-APROBAR RECHAZOS', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRREC');
        End;
      5:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','OTOCRE')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite OTORGAR CREDITOS', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','OTOCRE');
        End;
      6:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRCRE')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite APROBAR CREDITOS', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','APRCRE');
        End;
      7:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','GENCALEXT')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite GENERAR CALIFICACION EXTERNA EXTRAORDINARIA', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','GENCALEXT');
        End;
      8:Begin
          If DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','VALCALEXT')='N' Then MessageDlg('Su NIVEL DE AUTONOMIA No Le Permite VALIDAR CALIFICACION EXTERNA EXTRAORDINARIA', mtError, [mbOk], 0);
          Result:=DM1.CrgDescrip('CODNIV='+QuotedStr(Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.wUsuario)),'CRE_NIV_AUT_USU','USERNIV'))),'CRE_NIV_AUT','VALCALEXT');
        End;

 End;


end;

function TDM1.NroEval(xAsoId: String): String;
var xSQL,xResult:String;
begin
xSQL:='SELECT IDEVAL,FECEVAL,IDRESEVAL,ASOID,CREDID,CREFOTORG FROM EVAL_RES_CAB '+
      'WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID IS NULL AND NVL(ANUEVAL,''01'')<>''13'' AND IDRESEVAL=''0'' AND FECEVAL='+QuotedStr(DateToStr(DM1.FechaSys)) ;
xResult:='';
DM1.cdsQry3.Close;
DM1.cdsQry3.DataRequest(xSQL);
DM1.cdsQry3.Open;
If DM1.cdsQry3.RecordCount=1 Then
   Begin
       xResult:= DM1.cdsQry3.FieldByName('IDEVAL').AsString;
   End;
   DM1.cdsQry3.Close;
   Result:=xResult;



end;

function TDM1.ObtenerDigitoChequeoNuevoRUC(istrPrefijo, istrValor: String): String;
const
 astrPesos: array[1..10] of integer=(5,4,3,2,7,6,5,4,3,2);
 var
   intCount :Byte; intPesoTotal: Integer; intVAsociado: Integer; intVControl: Integer; intVPivot: Integer;  intDVC :Integer; strNuevoRUC :String;
begin
   strNuevoRUC:= istrPrefijo+istrValor;
   intPesoTotal := 0;
   For intCount := 1 To 10 Do
   Begin
      intPesoTotal := intPesoTotal + StrToInt(Copy(Trim(strNuevoRUC), intCount, 1)) * astrPesos[intCount];
   End;
   intVAsociado := ValInt(FloatToStr(intPesoTotal / 11));
   intVControl := intPesoTotal - (intVAsociado * 11);
   intVPivot := 11 - intVControl;
   case intVPivot of  10:intDVC := 0;  11:intDVC := 1;   else  intDVC := intVPivot; end;
   Result:=istrPrefijo+istrValor+IntToStr(intDVC);
end;

function TDM1.Ora_MontoAbn(xAsoid, xFecCalCulo: String): Currency;
var xSQL:String;
begin
xSQL:='SELECT NVL(SP_CALSALDO('+QuotedStr(xAsoId)+','+QuotedStr(xFecCalCulo)+'),0) SALDO FROM DUAL';
cdsMovCnt1.Close;
cdsMovCnt1.DataRequest(xSQL);
cdsMovCnt1.Open;
Result:=cdsMovCnt1.FieldByName('SALDO').AsCurrency;
cdsMovCnt1.Close;

end;

function TDM1.ValInt(Texto: String): Integer;
var xMont,xValor:String;
    I:Integer;
begin
   If Texto = '' Then Texto := '0';
   For I := 1 To Length(Trim(Texto)) Do
   Begin
       xMont:=Copy(Texto,I,1);
       If xMont = '.' Then Break;
          Begin
            xValor := Trim(xValor)+Trim(xMont);
          End;
   End;
   Result:=StrToInt(xValor);


end;

function TDM1.VerificaApertura(xFecOpe, xOfiDes: String): Boolean;
var xSQL:String;
begin
  Result:=False;
  xSQL:='SELECT CREFOTORG,OFDESID FROM CRE_APR_OPE WHERE CREFOTORG='+QuotedStr(xFecOpe)+' AND OFDESID='+QuotedStr(xOfiDes);
  If DM1.CountReg(xSQL) > 0 Then
     Begin
        Result:=True;
     End;

end;

function TDM1.VerificaCajas(xFecTrans, xOfiDes: String): Boolean;
var xSQL:String;
    xCaja01,xCaja02:Integer;
begin
    Result:=False;
    xSQL:='SELECT USUARIO FROM CAJA900 WHERE FECTRANS='+QuotedStr(xFecTrans)+' AND OFDESID='+QuotedStr(xOfiDes)+' AND ANULADO IS NULL GROUP BY USUARIO';
    xCaja01:=CountReg(xSQL);
    xSQL:='SELECT USUARIO FROM CAJA902 WHERE FECTRANS='+QuotedStr(xFecTrans)+' AND OFDESID='+QuotedStr(xOfiDes)+' GROUP BY USUARIO';
    xCaja02:=CountReg(xSQL);
    If xCaja01=xCaja02 Then
       Begin
           Result:=True;
       End;


end;

function TDM1.VerificaCierre(xFecOpe, xOfiDes: String): Boolean;
var xSQL,xFecCie:String;
begin
   Result := True;
   xSQL := 'SELECT MAX(FECTRANS) CREFOTORG FROM DB2ADMIN.CAJ_CON_APE_CIE WHERE'
   +' USUARIO ='+QuotedStr(DM1.wUsuario)
   +' AND FECTRANS < TRUNC(SYSDATE)'
   +' AND OFDESID = '+QuotedStr(xOfiDes);

   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;

   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      xFecCie := DM1.cdsQry.FieldByName('CREFOTORG').AsString;
   End;
   DM1.cdsQry.Close;

   If Length(Trim(xFecCie))>0 Then
   Begin
      xSQL := 'SELECT OFDESID,FECTRANS FROM CAJA902 WHERE FECTRANS = '+QuotedStr(xFecCie)
      +' AND OFDESID='+QuotedStr(xOfiDes)+' AND USUARIO='+QuotedStr(DM1.wUsuario);
      // If CountReg(xSQL) > 0 Then
      //    Result:=True
      // Else
      //    Result:=False;

      If CountReg(xSQL) > 0 Then
         Result := True
      Else
      Begin
         Result := False;
         sFechaSinCerrar := xFecCie;
      End;
   End;
end;

function TDM1.TipDes(xTipPre: String): String;
begin
cdsTCredito.Close;
cdsTCredito.DataRequest('SELECT TIP_DES FROM CRE110 WHERE TIPCREID= '+QuotedStr(Trim(xTipPre)));
cdsTCredito.Open;
If cdsTCredito.RecordCount=1 Then
   Result:=cdsTCredito.fieldbyname('TIP_DES').AsString
Else
   Result:='';

cdsTCredito.Close;


end;

procedure TDM1.EvaluaSaldos(xAsoId, xCreDid: String);
var xSQL:String;
begin
xSQL := 'BEGIN SP_SALDOTOTAL('+QuotedStr(xAsoId)+','+QuotedStr(xCreDid)+'); END;';
DM1.DCOM1.AppServer.EjecutaSQL(xSQL);
end;

function TDM1.NivelUsuario(xUser: String): Integer;
var xSQL:String;
begin
  xSQL:='SELECT USERID,USERNIV FROM CAJ_NIV_AUT_USU WHERE USERID='+QuotedStr(xUser);
  If DM1.CountReg(xSQL)=0 Then Result:=0
  Else
  Result:=StrToInt (Copy(DM1.CrgDescrip('USERID='+QuotedStr(xUser),'CAJ_NIV_AUT_USU','USERNIV'),2,1));
end;

procedure TDM1.CargasLista(xDNI: String);
var xSQL:String;
begin
    xSQL:='SELECT DNI, NUMLIB, APEPAT, APEMAT, NOMBRE, OTRDOC, LUGNAC, NOMPAD, NOMMAD, FECNAC, '+
          'ESTATURA, SEXO, ESTCIV, GRAINS, LUGDOM, RESTRICCIONES, FECINS, STAVOT, FECEMIDOC, '+
          'DIRECCION, FOTO, FIRMA, USUACT, FECACT FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI)+' AND '+
          'FECACT IN (SELECT MAX(FECACT) FROM SIOREN.SIO_CONSULTA_IDENTIDAD WHERE DNI='+QuotedStr(xDNI)+' ) ';
    DM1.cdsQry5.Close;
    DM1.cdsQry5.DataRequest(xSQL);
    DM1.cdsQry5.Open;
    If DM1.cdsQry5.RecordCount=1 Then
       Begin
          fDatReniec.ListaDatos.InsertRow('Nro. de Libro',DM1.cdsQry5.FieldByName('NUMLIB').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Libreta Electoral/DNI',DM1.cdsQry5.FieldByName('DNI').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Apellido Paterno',DM1.cdsQry5.FieldByName('APEPAT').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Apellido Materno',DM1.cdsQry5.FieldByName('APEMAT').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Nombres',DM1.cdsQry5.FieldByName('NOMBRE').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Documento Sustentatorio',DM1.cdsQry5.FieldByName('OTRDOC').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Lugar de Nacimiento',DM1.cdsQry5.FieldByName('LUGNAC').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Nombre del Padre',DM1.cdsQry5.FieldByName('NOMPAD').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Nombre de la Madre',DM1.cdsQry5.FieldByName('NOMMAD').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Fecha de Nacimiento',DM1.cdsQry5.FieldByName('FECNAC').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Estatura',DM1.cdsQry5.FieldByName('ESTATURA').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Sexo',DM1.cdsQry5.FieldByName('SEXO').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Estado Civil',DM1.cdsQry5.FieldByName('ESTCIV').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Grado de Instrucción',DM1.cdsQry5.FieldByName('GRAINS').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Lugar de Domicilio',DM1.cdsQry5.FieldByName('LUGDOM').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Restricciones',DM1.cdsQry5.FieldByName('RESTRICCIONES').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Fechade Inscripción',DM1.cdsQry5.FieldByName('FECINS').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Constancia de Votación',DM1.cdsQry5.FieldByName('STAVOT').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Fecha de Emisión Docum.',DM1.cdsQry5.FieldByName('FECEMIDOC').AsString ,True);
          fDatReniec.ListaDatos.InsertRow('Dirección',DM1.cdsQry5.FieldByName('DIRECCION').AsString ,True);
       End;
       DM1.cdsQry5.Close;


end;

function TDM1.CierreCaja(xFecOpe, xOfiDes: String): Boolean;
var xSQL:String;
begin
    Result:=False;
    xSQL:='SELECT USUARIO FROM CAJA902 WHERE FECTRANS='+QuotedStr(xFecOpe)+' AND OFDESID='+QuotedStr(xOfiDes)+' GROUP BY USUARIO';
    If CountReg(xSQL)=1 Then
       Begin
          Result:=True;
       End;
end;

function TDM1.ControlaEfectivo(xAsoid, xFecha, xTrans, xUsuario,
  xOfiDes: String; xMonto: Currency): Boolean;
var
   xSQL:String;
   xIngreso,xEgreso:Currency;
begin
// INGRESOS
   xSQL:='SELECT NVL(SUM(NVL(INGRESO,0)),0) INGRESO '
        +'FROM (SELECT ''01'' ID,''ASIGNADO'' DESID,NVL(SUM(NVL(MONASIGN,0)),0) INGRESO '
        +'      FROM CAJA900 '
        +'      WHERE USUARIO='+QuotedStr(xUsuario)+' AND FECTRANS='+QuotedStr(xFecha)
        +'        AND OFDESID='+QuotedStr(xOfiDes)+' AND NVL(ANULADO,''N'')<>''S'' '
        +'      UNION '
        +'      SELECT ''02'' ID,''CUOTASCOB'' DESID,NVL(SUM((NVL(CREMTOCOB,0))),0) INGRESO '
        +'      FROM CRE310 '
        +'      WHERE CREFPAG='+QuotedStr(xFecha)+' AND FORPAGID=''02'' AND USUARIO='+QuotedStr(xUsuario)
        +'        AND CREESTID NOT IN (''04'',''13'',''99'') '
        +'        AND OFDESID='+QuotedStr(xOfiDes)
        +'      UNION '
        +'      SELECT ''03'' ID,''APORTESCOB'' DESID,NVL(SUM((NVL(TRANSMTO,0))),0) INGRESO '
        +'      FROM APO301 '
        +'      WHERE TRANSFOPE='+QuotedStr(xFecha)+' AND FORPAGOID=''02'' AND USUARIO='+QuotedStr(xUsuario)
        +'        AND TRANSINTID=''APO'' AND OFDESID='+QuotedStr(xOfiDes)
        +'      UNION '
        +'      SELECT ''04'' ID,''SERVICIOS'' DESID,NVL(SUM(NVL(NCOMTOORI,0)),0) INGRESO '
        +'      FROM CXC303 '
        +'      WHERE CCFEMIS='+QuotedStr(xFecha)+' AND TMONID=''N'' '
        +'        AND NCOUSER='+QuotedStr(xUsuario)+' AND NCOESTADO=''C'' '
        +'      UNION '
        +'      SELECT ''05'' ID,''DEV.AL FSC'' DESID,NVL(SUM(NVL(IMP_COB_DEU,0)),0) INGRESO '
        +'      FROM COB_FSC_PAGOS_AL_FSC '
        +'      WHERE FEC_CRE_COB_FSC='+QuotedStr(xFecha)+'  AND USU_COB_DEU='+QuotedStr(xUsuario)
        +'            AND EST_COB_COD NOT IN (''13'',''04'') AND OFI_CREACION='+QuotedStr(xOfiDes)
        +'            AND FORPAGID=''02'')';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xIngreso:=DM1.cdsQry6.FieldByName('INGRESO').AsCurrency;
   DM1.cdsQry6.Close;
   // EGRESOS
   xSQL:='SELECT NVL(SUM(NVL(EGRESO,0)),0) EGRESO FROM '+
      '(SELECT ''01'' ID,''DESEMBOLSO'' IDDES,NVL(SUM(NVL(MONTOSOL,0)),0) EGRESO FROM DESEFE WHERE FECPAGO='+QuotedStr(xFecha)+' AND ANULADO=''N'' AND USUARIO='+QuotedStr(xUsuario)+' AND CODOFI='+QuotedStr(xOfiDes)+' UNION '+
      'SELECT ''02'' ID,''DEV CUOTAS'' IDDES,NVL(SUM(NVL(MONTOSOL,0)),0) EGRESO FROM  DES_DEV_EFE WHERE FECPAGO='+QuotedStr(xFecha)+' AND ANULADO=''N'' AND USUARIO='+QuotedStr(xUsuario)+' AND CODOFI='+QuotedStr(xOfiDes)+' UNION '+
      'SELECT ''03'' ID,''DEV APORTES'' IDDES,NVL(SUM(NVL(MONTOSOL,0)),0) EGRESO FROM  DES_DEV_APO_EFE WHERE FECPAGO='+QuotedStr(xFecha)+' AND ANULADO=''N'' AND USUARIO='+QuotedStr(xUsuario)+' AND CODOFI='+QuotedStr(xOfiDes)+' UNION '+
      'SELECT ''04'' ID,''MOVILIDADES'' IDDES,NVL(SUM(NVL(B.MONPAG,0)),0) EGRESO FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B WHERE A.CIAID = B.CIAID(+) AND A.NUMERO = B.NUMERO(+) AND TO_DATE(A.FECPAGO) = '+QuotedStr(xFecha)+' AND B.MONPAG > 0 AND A.USUPAGO = '+QuotedStr(xUsuario)+ ' UNION '+
      'SELECT ''05'' ID,''DEV EXCESO FSC'' IDDES,NVL(SUM(NVL(MONTOSOL,0)),0) EGRESO FROM  COB_DEV_EXC_FSC WHERE FECPAGO='+QuotedStr(xFecha)+' AND ANULADO=''N'' AND USUARIO='+QuotedStr(xUsuario)+' AND CODOFI='+QuotedStr(xOfiDes)+') ';
   DM1.cdsQry6.Close;
   DM1.cdsQry6.DataRequest(xSQL);
   DM1.cdsQry6.Open;
   xEgreso:=DM1.cdsQry6.FieldByName('EGRESO').AsCurrency;
   DM1.cdsQry6.Close;
   Result:=False;
   If (xIngreso-xEgreso) > 0 Then
   Begin
       If (xIngreso-xEgreso)>=xMonto Then
          Result:=True;
   End;
end;


procedure TDM1.ExportaGridExcel(xDataGrid: TwwDBGrid; xFileName: String);
begin
   Screen.Cursor := crHourGlass;
   With xDataGrid, xDataGrid.ExportOptions Do
   Begin
      ExportType:= wwgetSYLK;
      FileName := xFileName+'.slk';
      Save;
      If Not (esoClipboard In Options) Then
         ShellExecute(Handle, 'Open', PChar(xDataGrid.exportoptions.Filename),Nil, Nil, sw_shownormal);
   End;
   Screen.Cursor := crDefault;
    // SIEMPRE DEJAR VISIBLE EL GRID..XQ SINO SALE ERROR A LA HORA DE GENERAR EL REPORTE EN EXCEL
end;


// VALIDAR FALLECIDOS
(******************************************************************************)
function TDM1.isAsociadoFallecido(ICAMPO:STRING;IVALOR:string):boolean;
var xSQL:string;
    xCount:integer;
begin
   xSQL:='SELECT ASOID FROM APO201 WHERE ' +ICAMPO+ ' = ' +QuotedStr(IVALOR) + ' AND FALLECIDO = ''S''';
   cdsQry.Close;
   cdsQry.DataRequest(xSQL);
   cdsQry.Open;
   xCount := cdsQry.RecordCount;
   cdsQry.Close;
   Result := xCount>0;
end;
(******************************************************************************)


function TDM1.ControlImpresion(xAsoId, xCredId, xTipo: string): Boolean;
var xSQL:String;
begin
      If xTipo='CUO' Then
          xSQL:='SELECT ASOID FROM CRE310 WHERE ASOID='+QuotedStr(xAsoId)+' AND CREDID='+QuotedStr(xCredId)+' AND TIPNABO=''I'' AND FORPAGID=''02'' AND CREESTID NOT IN (''04'',''13'',''99'') ';
      If xTipo='APO' Then
          xSQL:='SELECT ASOID FROM APO301 WHERE ASOID='+QuotedStr(xAsoid)+' AND TRANSNOPE='+QuotedStr(xCredId)+' AND FORPAGOID=''02'' AND TRANSINTID=''APO'' AND  APOFNP=''I'' ';
          
      Result := False;
      If CountReg(xSQL) > 0 Then Result := True;

end;


// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
function TDM1.FTrunc_ORA( nImporte : Double; nDecimales : integer ) : Double;
var
   nImporteT : Double;
   xSQL : String;
Begin
  xSQL:='select trunc( ' + floattostr(nImporte) + ', '+ inttostr(nDecimales) +' ) resultado from dual';
  DM1.cdsRound.Close;
  DM1.cdsRound.Datarequest( xSQL );
  DM1.cdsRound.Open;
  Result := DM1.cdsRound.FieldByname('resultado').AsFloat;
End;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


// Inicio HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos
function TDM1.FRoundUp_ORA( nImporte : Double; nDecimales : integer ) : Double;
var
   nImporteT : Double;
   xSQL : String;
Begin
  if nDecimales=0 then
     xSQL:='select ceil( ' + floattostr(nImporte) + ' ) resultado from dual';
  if nDecimales=1 then
     xSQL:='select ceil( ' + floattostr(nImporte) + ' * 10 ) / 10 resultado from dual';
  if nDecimales=2 then
     xSQL:='select ceil( ' + floattostr(nImporte) + ' * 100 ) / 100 resultado from dual';
  if nDecimales=3 then
     xSQL:='select ceil( ' + floattostr(nImporte) + ' * 1000 ) / 1000 resultado from dual';

  DM1.cdsRound.Close;
  DM1.cdsRound.Datarequest( xSQL );
  DM1.cdsRound.Open;
  Result := DM1.cdsRound.FieldByname('resultado').AsFloat;
End;
// Fin  HPC_201902_CAJ          : Redondeo a favor del docente en Ingresos y Egresos


// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
procedure TDM1.ConexionON( Usuario, DirIp, Modulo, IdeConex, IdPc : String);
Var
   xSQL : String;
begin
   xSQL:='BEGIN '
        +   'INSERT INTO db2admin.ACCESOS_LOG(IDPC, IDEREG, APLCLIENTE, IPCLIENTE, USUCLIENTE, FECHORREGING) '
        +   'VALUES ('+QuotedStr(IdPc)+','+QuotedStr(Ideconex)+','+QuotedStr(Modulo)+','
                      +QuotedStr(DirIp)+','+QuotedStr(Usuario)+', SYSDATE ); '
        +   'COMMIT; '
        +'END;';
   try
      DCOM1.AppServer.EjecutaSql(xSQL);
   except
   end;
end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja


// Inicio HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja
procedure TDM1.ConexionOFF( Usuario, IdeConex: String);
Var
   xSQL : String;
begin
   xSQL:='BEGIN '
        +  'UPDATE db2admin.ACCESOS_LOG '
        +    ' SET FECHORREGOUT=SYSDATE '
        +  ' WHERE USUCLIENTE= '+QuotedStr(Usuario)
        +  '   AND IDEREG    = '+QuotedStr(Ideconex)+'; '
        +  'COMMIT; '
        +'END;';
   try
      DCOM1.AppServer.EjecutaSql(xSQL);
   except
   end;
end;
// Fin  HPC_201910_CAJ          : Mejoras al Reporte de Movimientos de Caja


Function TDM1.ConsultaReniec(xAsodni:String;xCodOpcion:String;xUsuReg:String;xIrReniec:Boolean): TlkJSONobject;
var
 HTTP1: TIdHTTP;
 Json: string;
 sResponse: string;
 JsonToSend: TStringStream;
 sServidorWeb : String;
 jsonBase:TlkJSONbase;
begin
   Screen.Cursor := crHourGlass;
   try
     sServidorWeb:=DM1.CrgDescrip('COD_PAR=' + QuotedStr('01'), 'CRE_PAR_GEN_SIS', 'URL_SERVICE_GENERAL');
     sServidorWeb:=sServidorWeb+'/reniec/buscarenReniec';
     Json:='{'
            +  '"ASODNI":"'+xAsodni+'",'
            +  '"CODAPLI":"'+'109'+'", '
            +  '"CODOPCION":"'+xCodOpcion+'", '
            +  '"PROCESO":1, '
            +  '"CODARECARCONS":19,';
     if xIrReniec then

     else
        Json:= Json +  '"IRRENIEC":false,';
     Json:=
     Json   +  '"USUREG":"'+xUsuReg+'", '
            +  '"DISPOSITIVO":"'+'DESKTOP'+'", '
            +  '"OS":"'+'WINDOWS'+'", '
            +  '"USERAGENT":"'+'DELPHI'+'", '
            +  '"OPCION":1 '
            +'}';
     try
       JsonToSend := TStringStream.Create(Utf8Encode(Json));
       HTTP1 := TIdHTTP.Create(Self);
       HTTP1.Request.ContentType := 'application/json';
       try
          sResponse := HTTP1.Post(sServidorWeb, JsonToSend);
          jsonBase := TlkJSON.ParseText(sResponse);
          Result := TlkJSONobject(jsonBase);
       except
         on E: Exception do
         begin
           Screen.Cursor := crDefault;
           MessageDlg('NO ES POSIBLE CONECTAR CON EL SERVICIO CONSULTA RENIEC!', mtError,[mbOk],0);
           Result := NIL;
         end;
       end;
     finally
       jsonToSend.Free;
       http1.Free;
     end;
   finally
     Screen.Cursor := crDefault;
   end;
End;

end.
