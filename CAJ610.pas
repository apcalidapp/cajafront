Unit CAJ610;

////////////////////////////////////////////////////////////////////////
// Inicio Uso Estándares   : 01/08/2011
// Unidad                  : CAJ610.pas
// Formulario              : FDepProsegur
// Fecha de Creación       : 30/06/2011
// Autor                   : Hugo Noriega
// Objetivo                : Movimientos de Caja
//
// Actualizaciones:
// HPP_201108_CAJ    : por RMZ - SE ADICONA EL CONCEPTO DE EGRESOS DE DEVOLUCIONES DE EXCESOS DEL FSC
// HPP_201117_CAJ	   : 28/12/2011  -  Agregar Depositos en Boveda, Faltante y Sobrantes
// DPP_201201_CAJ    : Se realiza el pase a producción a partir del pase HPC_201117_CAJ
// HPC_201202_CAJ    : por RMZ se maneja es LookupTable en la parte de programacion y se retira de la parte de diseño
// DPP_201204_CAJ    : Se realiza el pase a producción a partir del HPC_201202_CAJ
// HPC_201704_CAJ    : Modificar opción movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
//                     Modificar opción informes de movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
// HPC_201903_CAJ    : Modificar el Saldo caja por Concepto de Redondeo

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, fcButton, fcImgBtn, fcShapeBtn, StdCtrls, Buttons, ExtCtrls,
   wwdblook, wwdbdatetimepicker, Grids, Wwdbigrd, Wwdbgrid, DB, DBClient;

Type
   TfMovCaja = Class(TForm)
      BitSalir: TBitBtn;
      BitMostrar: TfcShapeBtn;
      DBLkOfiDes: TwwDBLookupCombo;
      EdtOfiDes: TEdit;
      lblTit: TLabel;
      lblUsr: TLabel;
      DBLUsuarios: TwwDBLookupCombo;
      Panel1: TPanel;
      Panel2: TPanel;
      DtpFecOpe: TwwDBDateTimePicker;
      dtgIng: TwwDBGrid;
      dtgEgr: TwwDBGrid;
      Label1: TLabel;
      Label2: TLabel;
      dsIngresos: TDataSource;
      cdsIngresos: TClientDataSet;
      cdsEgresos: TClientDataSet;
      dsEgresos: TDataSource;
      pnlResultado: TPanel;
      Label3: TLabel;
      lblImporte: TLabel;
      lblFecOperacion: TLabel;
      Procedure BitSalirClick(Sender: TObject);
      Procedure BitMostrarClick(Sender: TObject);
      Procedure FormActivate(Sender: TObject);
      Procedure DBLkOfiDesChange(Sender: TObject);
      Procedure EdtOfiDesChange(Sender: TObject);
      Procedure DtpFecOpeChange(Sender: TObject);
   Private
      { Private declarations }
      Procedure CargarCajeros();
   Public
      { Public declarations }
   End;

Var
   fMovCaja: TfMovCaja;

Implementation

Uses CAJDM1, CAJ401c;

{$R *.dfm}

Procedure TfMovCaja.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfMovCaja.BitMostrarClick(Sender: TObject);
Var
   xSQL,
      xSQL2,
      xExiste: String;
   xImporte01, xImporte02: Currency;
Begin

   If trim(DBLkOfiDes.Text) = '' Then
   Begin
      MessageDlg('Debe seleccionar el Origen de Operaciones', mtInformation, [mbOk], 0);
      DBLkOfiDes.SetFocus;
      exit;
   End;
   If trim(DBLUsuarios.Text) = '' Then
   Begin
      MessageDlg('Debe seleccionar el Cajero', mtInformation, [mbOk], 0);
      DBLUsuarios.SetFocus;
      exit;
   End;
   Screen.Cursor := crHourglass;

   xSQL := 'SELECT USUARIO,FECTRANS,'
      + '        NVL(MONASIGN,0)MONASIGN,NVL(MONASIGN_BOV,0)MONASIGN_BOV,NVL(MONASIGN_REM,0)MONASIGN_REM,'
      + '        NVL(MONCUOT,0)MONCUOT,NVL(MONAPOR,0)MONAPOR,NVL(MONDESEM,0)MONDESEM,NVL(MONDEVOL,0)MONDEVOL,'
      + '        OFDESID,NVL(MONDEVAPO,0)MONDEVAPO,NVL(MONOTROS,0)MONOTROS,NVL(MONMOVI,0)MONMOVI,NVL(MONSER,0)MONSER,'
      + '        NVL(MONDEPCTA,0)MONDEPCTA,NVL(MONDEVFSC,0)MONDEVFSC, NVL(MONDEVEXCFSC,0)MONDEVEXCFSC, '
      + '        NVL(DEPEFE,0)+NVL(DEPREM,0) DEPBANREM,  '
      + '        NVL(DEVBOV,0)DEVBOV, NVL(INGSOB,0)INGSOB, NVL(EGRFAL,0)EGRFAL '
      //Inicio HPC_201704_CAJ
      //Modificar opción movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
      + ',       NVL(MONDEPBNGF,0) MONDEPBNGF '
      //Fin HPC_201704_CAJ
      // Inicio HPC_201903_CAJ    : Modificar el Saldo caja por Concepto de Redondeo
      + ',       NVL(MONREDREC,0) MONREDREC '
      // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
      + 'FROM CAJA902 A '
      + 'WHERE USUARIO=' + QuotedStr(DBLUsuarios.Text)
      + ' AND FECTRANS=' + QuotedStr(DtpFecOpe.Text)
      + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text);
   DM1.cdsQry.Close;
   DM1.cdsQry.DataRequest(xSQL);
   DM1.cdsQry.Open;
   xExiste := 'N';
   If DM1.cdsQry.RecordCount > 0 Then
   Begin
      xExiste := 'S';
   End;

   xSQL2 := 'SELECT FECPAGO, USUPAGO, SUM(IMPMOVSOL) IMPMOVSOL, SUM(IMPSERSOL) IMPSERSOL '
      + 'FROM ( '
      // Movilidades
   + 'SELECT A.CIAID, A.NUMERO, B.MONPAG IMPMOVSOL, 0 IMPSERSOL, 0 IMPSERDOL, '
      + 'TRUNC(B.FECPAGO) FECPAGO, B.USUPAGO '
      + 'FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B '
      + 'WHERE A.CIAID = B.CIAID(+) '
      + '  AND A.NUMERO = B.NUMERO(+) '
      + '  AND TRUNC(A.FECPAGO) = ' + QuotedStr(DtpFecOpe.Text) + ' '
      + '  AND B.MONPAG > 0 '
      + '  AND A.USUPAGO = ' + QuotedStr(DBLUsuarios.Text) + ' '
      + 'UNION ALL '
      // Servicios
   + 'SELECT CIAID, CCNODOC, 0 IMPMOVSOL, '
      + 'CASE WHEN A.TMONID=''N'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERSOL, '
      + 'CASE WHEN A.TMONID=''D'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERDOL, '
      + 'A.CCFEMIS, A.NCOUSER '
      + 'FROM CXC303 A '
      + 'WHERE A.CIAID=''02'' '
      + 'AND CCFEMIS = ' + QuotedStr(DtpFecOpe.Text) + ' AND A.NCOESTADO in (''C'') '
      + 'AND A.NCOUSER = ' + QuotedStr(DBLUsuarios.Text) + ' '
      + ') A, CAJA902 B '
      + 'WHERE TRUNC(FECPAGO) = B.FECTRANS(+) AND USUPAGO = USUARIO(+) '
      + 'GROUP BY FECPAGO, USUPAGO '
      + 'ORDER BY FECPAGO';

   xSQL2 := 'SELECT FECPAGO, USUPAGO, NVL(SUM(IMPMOVSOL),0) IMPMOVSOL, '
      + '           NVL(SUM(IMPSERSOL),0) IMPSERSOL, NVL(SUM(IMPSERDOL),0) IMPSERDOL '
      + '  FROM ( '
      //Movilidades
      + '          SELECT A.CIAID, A.NUMERO, B.MONPAG IMPMOVSOL, 0 IMPSERSOL, 0 IMPSERDOL, '
      + '                 TRUNC(B.FECPAGO) FECPAGO, B.USUPAGO '
      + '            FROM CAJ_ORD_PAG_CAB A, CAJ_ORD_PAG_DET B '
      + '           WHERE A.CIAID = B.CIAID(+) '
      + '             AND A.NUMERO = B.NUMERO(+) '
      + '             AND B.MONPAG > 0 '
      + '             AND TRUNC(A.FECPAGO) = ' + QuotedStr(DtpFecOpe.Text) + ' '
      + '             AND A.USUPAGO = ' + QuotedStr(DBLUsuarios.Text) + ' '
      + '           UNION ALL '
      //Servicios
      + '          SELECT CIAID, CCNODOC, 0 IMPMOVSOL, '
      + '                 CASE WHEN A.TMONID=''N'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERSOL, '
      + '                 CASE WHEN A.TMONID=''D'' AND A.NCOESTADO=''C'' THEN A.NCOMTOORI ELSE 0 END IMPSERDOL, '
      + '                 A.CCFEMIS, A.NCOUSER '
      + '            FROM CXC303 A '
      + '           WHERE A.CIAID=''02'' '
      + '             AND A.NCOESTADO in (''C'') '
      + '             AND CCFEMIS = ' + QuotedStr(DtpFecOpe.Text)
      + '             AND A.NCOUSER = ' + QuotedStr(DBLUsuarios.Text) + ' '
      + '        )'
      + '  GROUP BY FECPAGO, USUPAGO '
      + '  ORDER BY FECPAGO';

   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSQL2);
   DM1.cdsQry2.Open;

   cdsIngresos.EmptyDataSet;
   TNumericField(cdsIngresos.fieldbyname('IMPORTE')).DisplayFormat:='###,##0.00';

   cdsIngresos.Append;
   cdsIngresos.FieldByName('ID').AsString := '01';
   cdsIngresos.FieldByName('IDDES').AsString := 'ASIGNADO - BOVEDA';
   If xExiste = 'S' Then
     begin
      if ((DM1.cdsQry.FieldByName('MONASIGN_BOV').Asfloat+DM1.cdsQry.FieldByName('MONASIGN_REM').Asfloat)>0) then
          cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONASIGN_BOV').Asfloat
      else
          cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONASIGN').Asfloat;

     end
   Else
      cdsIngresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONASIGN', 'CAJA900', 'FECTRANS=' + QuotedStr(DtpFecOpe.Text) + ' AND ANULADO IS NULL  AND USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND NVL(TIP_ASIGN_ID,''BOV'') = ''BOV''');
   cdsIngresos.Post;

   cdsIngresos.Append;
   cdsIngresos.FieldByName('ID').AsString := '02';
   cdsIngresos.FieldByName('IDDES').AsString := 'ASIGNADO - REMESA';
   If xExiste = 'S' Then
   begin
      if ((DM1.cdsQry.FieldByName('MONASIGN_BOV').Asfloat+DM1.cdsQry.FieldByName('MONASIGN_REM').Asfloat)>0) THEN
         cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONASIGN_REM').Asfloat
      else
         cdsIngresos.FieldByName('IMPORTE').Asfloat := 0.0;
   end
   else
      cdsIngresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONASIGN', 'CAJA900', 'FECTRANS=' + QuotedStr(DtpFecOpe.Text) + ' AND ANULADO IS NULL  AND USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND NVL(TIP_ASIGN_ID,''BOV'') = ''REM''');
   cdsIngresos.Post;

   cdsIngresos.Append;
   cdsIngresos.FieldByName('ID').AsString := '03';
   cdsIngresos.FieldByName('IDDES').AsString := 'CUOTAS PAGADAS';
   If xExiste = 'S' Then
      cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONCUOT').Asfloat
   Else
      cdsIngresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('CREMTOCOB', 'CRE310', 'CREFPAG=' + QuotedStr(DtpFecOpe.Text) + ' AND FORPAGID=''02'' AND CREESTID<>''13'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
   cdsIngresos.Post;

   cdsIngresos.Append;
   cdsIngresos.FieldByName('ID').AsString := '04';
   cdsIngresos.FieldByName('IDDES').AsString := 'APORTES PAGADOS';
   If xExiste = 'S' Then
      cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONAPOR').Asfloat
   Else
      cdsIngresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('TRANSMTO', 'APO301', 'TRANSFOPE=' + QuotedStr(DtpFecOpe.Text) + ' AND FORPAGOID=''02'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
   cdsIngresos.Post;

   cdsIngresos.Append;
   cdsIngresos.FieldByName('ID').AsString := '05';
   cdsIngresos.FieldByName('IDDES').AsString := 'COBRANZA X SERVICIOS';
   cdsIngresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry2.FieldByName('IMPSERSOL').Asfloat;




  //ADICIONA A LA CONSULTA EL NUEVO CONCEPTO DE DEVOLUCION AL FSC
    cdsIngresos.Append;
    cdsIngresos.FieldByName('ID').AsString:='06';
    cdsIngresos.FieldByName('IDDES').AsString:='DEVOLUCION AL FSC';
    If xExiste='S' Then
       cdsIngresos.FieldByName('IMPORTE').AsString:=DM1.cdsQry.FieldByName('MONDEVFSC').AsString
    Else
       cdsIngresos.FieldByName('IMPORTE').AsString:=FloatTostr(fConcDes.crgValor('IMP_COB_DEU', 'COB_FSC_PAGOS_AL_FSC','FOPERAC='+QuotedStr(DtpFecOpe.Text)+' AND  FORPAGID=''02'' AND EST_COB_COD NOT IN (''13'',''04'') AND USU_COB_DEU='+QuotedStr(DBLUsuarios.Text)) );

    cdsIngresos.Append;
    cdsIngresos.FieldByName('ID').AsString:='07';
    cdsIngresos.FieldByName('IDDES').AsString:='SOBRANTE FISICO';
    If xExiste='S' Then
       cdsIngresos.FieldByName('IMPORTE').AsString:=DM1.cdsQry.FieldByName('INGSOB').AsString
    Else
       cdsIngresos.FieldByName('IMPORTE').AsString:=FloatTostr(fConcDes.crgValor('IMPORTE', 'CAJ_REG_DEP_REM','FECHA='+QuotedStr(DtpFecOpe.Text)+' and TIP_TRAN=''ISF'' and USUARIO='+QuotedStr(DBLUsuarios.Text)+' and NVL(ANULADO,''N'')<>''S''' ) );



   cdsIngresos.Post;

   cdsEgresos.EmptyDataSet;
   TNumericField(cdsEgresos.fieldbyname('IMPORTE')).DisplayFormat:='###,##0.00';

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '01';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEPOSITOS CUENTA DE AHORROS';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDEPCTA').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.MonDeposito(DtpFecOpe.Text, DBLUsuarios.Text);
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '02';
   cdsEgresos.FieldByName('IDDES').AsString := 'DESEMBOLSO DE CREDITOS';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDESEM').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONTOSOL', 'DESEFE', 'FECPAGO=' + QuotedStr(DtpFecOpe.Text) + ' AND ANULADO<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '03';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEVOLUCIONES(CUOTAS)';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDEVOL').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONTOSOL', 'DES_DEV_EFE', 'FECDES=' + QuotedStr(DtpFecOpe.Text) + ' AND ANULADO<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '04';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEVOLUCIONES(APORTES)';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDEVAPO').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONTOSOL', 'DES_DEV_APO_EFE', 'FECDES=' + QuotedStr(DtpFecOpe.Text) + ' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '05';
   cdsEgresos.FieldByName('IDDES').AsString := 'MOVILIDAD/REPRESENTANTES';
   cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry2.FieldByName('IMPMOVSOL').Asfloat;
   cdsEgresos.Post;


   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '06';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEVOLUCIONES(EXCESOS FSC)';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDEVEXCFSC').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONTOSOL', 'COB_DEV_EXC_FSC', 'FECDES=' + QuotedStr(DtpFecOpe.Text) + ' AND NVL(ANULADO,''X'')<>''S'' AND FLGDES=''S'' AND USUARIO=' + QuotedStr(DBLUsuarios.Text));
    cdsEgresos.Post;



   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '07';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEPOSITOS BANCOS/REMESAS';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('DEPBANREM').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('IMPORTE', 'CAJ_REG_DEP_REM','FECHA='+QuotedStr(DtpFecOpe.Text)+' and TIP_TRAN IN (''DEP'',''REM'') and USUARIO='+QuotedStr(DBLUsuarios.Text)+' and NVL(ANULADO,''N'')<>''S''' ) ;
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '08';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEVOLUCION BOVEDA';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('DEVBOV').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('IMPORTE', 'CAJ_REG_DEP_REM','FECHA='+QuotedStr(DtpFecOpe.Text)+' and TIP_TRAN=''BOV'' and USUARIO='+QuotedStr(DBLUsuarios.Text)+' and NVL(ANULADO,''N'')<>''S''' ) ;
   cdsEgresos.Post;

   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '09';
   cdsEgresos.FieldByName('IDDES').AsString := 'FALTANTE FISICO';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('EGRFAL').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('IMPORTE', 'CAJ_REG_DEP_REM','FECHA='+QuotedStr(DtpFecOpe.Text)+' and TIP_TRAN=''EFF'' and USUARIO='+QuotedStr(DBLUsuarios.Text)+' and NVL(ANULADO,''N'')<>''S''' ) ;
   cdsEgresos.Post;

   //Inicio HPC_201704_CAJ
   //Modificar opción movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '10';
   cdsEgresos.FieldByName('IDDES').AsString := 'DEPÓSITOS BN GESFON';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONDEPBNGF').Asfloat
   Else
      cdsEgresos.FieldByName('IMPORTE').Asfloat := fConcDes.crgValor('MONPAG', 'CAJA_SOL_DES_CAB', 'CIAID = ''02'' AND FPAGOID=''16'' AND ESTADO=''SD-PAG'' AND USUCONTA=' + QuotedStr(DBLUsuarios.Text) + ' AND TRUNC(FECRECBAN,''DD'') =' + QuotedStr(DtpFecOpe.Text));
   cdsEgresos.Post;
   //Fin HPC_201704_CAJ

   // Inicio HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo
   cdsEgresos.Append;
   cdsEgresos.FieldByName('ID').AsString := '11';
   cdsEgresos.FieldByName('IDDES').AsString := 'REDONDEO DINERARIO';
   If xExiste = 'S' Then
      cdsEgresos.FieldByName('IMPORTE').Asfloat := DM1.cdsQry.FieldByName('MONREDREC').Asfloat
   Else
   begin
      xSQL2:='SELECT NVL(SUM(REDONDEO),0) REDONDEO FROM ( '
            +  'SELECT USUARIO, NROOPE, FOPERAC, SUM(CREMTOCOB), '
            +         'TRUNC(SUM(CREMTOCOB),1), SUM(CREMTOCOB)-TRUNC(SUM(CREMTOCOB),1) REDONDEO '
            +   ' FROM CRE310 A '
            +  ' WHERE CREFPAG='+QuotedStr(DtpFecOpe.Text)+' AND USUARIO='+QuotedStr(DBLUsuarios.Text)
            +    ' AND FORPAGID=''02'' AND CREESTID<>''13'' AND OFDESID='+QuotedStr(DBLkOfiDes.Text)
            +  ' GROUP BY USUARIO, NROOPE, FOPERAC '
            +' union all '
            +  'SELECT USUARIO, TRANSNOPE, TRANSFOPE FECPAGO, sum(TRANSMTO), '
            +         'TRUNC(SUM(TRANSMTO),1) REC_REDONDEO, '
            +         'SUM(TRANSMTO) - TRUNC(SUM(TRANSMTO),1) REC_DESCUENTO '
            +   ' FROM APO301 '
            +  ' WHERE TRANSFOPE=' + QuotedStr(DtpFecOpe.Text) + ' AND FORPAGOID=''02'' '
            +    ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text) + ' AND OFDESID=' + QuotedStr(DBLkOfiDes.Text)
            +  ' GROUP BY USUARIO, TRANSNOPE, TRANSFOPE '

            +' UNION ALL  '
            +  'SELECT USU_COB_DEU, NROOPE, FEC_CRE_COB_FSC FECPAGO, IMP_COB_DEU TRANSMTO, '
            +   'TRUNC(IMP_COB_DEU,1) REC_REDONDEO, '
            +   'IMP_COB_DEU -  TRUNC(IMP_COB_DEU,1) REC_DESCUENTO '
            + ' FROM COB_FSC_PAGOS_AL_FSC '
            +' WHERE FEC_CRE_COB_FSC=' + QuotedStr(DtpFecOpe.Text) + ' AND FORPAGID=''02'' '
            +  ' AND EST_COB_COD NOT IN (''13'',''04'') '
            +  ' AND USU_COB_DEU=' + QuotedStr(DBLUsuarios.Text)
            +  ' AND IMP_COB_DEU-TRUNC(IMP_COB_DEU,1)> 0 '

            +' union all '
            +  'SELECT USUARIO, CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DESEFE '
            +' WHERE FECPAGO=' + QuotedStr(DtpFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO=' + QuotedStr(DBLUsuarios.Text)
            +  ' AND CODOFI =' + QuotedStr(DBLkOfiDes.Text)
            +  ' AND (CEIL(MONTOSOL * 10) / 10) -  MONTOSOL>0 '
            +' union all '
            +  'SELECT USUARIO, CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DES_DEV_EFE '
            +' WHERE FECDES  = '+QuotedStr(DtpFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DBLUsuarios.Text) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
            +' union all '
            +  'SELECT USUARIO, ASONUMDEV CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM DES_DEV_APO_EFE '
            +' WHERE FECDES  = '+QuotedStr(DtpFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DBLUsuarios.Text) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)
            +' union all '
            +  'SELECT USUARIO, ASONUMDEV CREDID, FECPAGO, MONTOSOL, '
            +   'CEIL(MONTOSOL * 10) / 10 REC_REDONDEO, '
            +   '(CEIL(MONTOSOL * 10) / 10) -  MONTOSOL REC_DESCUENTO '
            + ' FROM COB_DEV_EXC_FSC '
            +' WHERE FECDES  = '+QuotedStr(DtpFecOpe.Text)+' AND NVL(ANULADO,''N'')<>''S'' AND FLGDES=''S'' '
            +  ' AND USUARIO = '+ QuotedStr(DBLUsuarios.Text) +' AND CODOFI=' + QuotedStr(DBLkOfiDes.Text)

            +' ) ';
      DM1.cdsRound.Close;
      DM1.cdsRound.DataRequest( xSQL2 );
      DM1.cdsRound.Open;
      cdsEgresos.FieldByName('IMPORTE').Asfloat:=DM1.cdsRound.FIELDBYNAME('REDONDEO').AsFloat;
   end;
   cdsEgresos.Post;
   // Fin  HPC_201903_CAJ    : Modificar el Saldo de caja por Concepto de Redondeo

   xImporte01 := 0;
   cdsIngresos.First;
   While Not cdsIngresos.Eof Do
   Begin
      xImporte01 := xImporte01 + cdsIngresos.FieldByName('IMPORTE').Asfloat;
      cdsIngresos.Next;
   End;
   dtgIng.ColumnByName('IDDES').FooterValue := 'Total';
   dtgIng.ColumnByName('IMPORTE').FooterValue := FloatToStrF(xImporte01, ffNumber, 20, 2);

   xImporte02 := 0;
   cdsEgresos.First;
   While Not cdsEgresos.Eof Do
   Begin
      xImporte02 := xImporte02 + cdsEgresos.FieldByName('IMPORTE').Asfloat;
      cdsEgresos.Next;
   End;

   dtgEgr.ColumnByName('IDDES').FooterValue := 'Total';
   dtgEgr.ColumnByName('IMPORTE').FooterValue := FloatToStrF(xImporte02, ffNumber, 20, 2);

   lblImporte.Caption := 'S/. ' + DM1.FormatoNumeros(FloatToStr(xImporte01 - xImporte02));

   Screen.Cursor := crDefault;

   DM1.cdsQry.Close;
End;

Procedure TfMovCaja.FormActivate(Sender: TObject);
Var
   xSQL: String;
Begin
   xSQL := 'SELECT OFDESID,OFDESNOM FROM APO110 WHERE SUBSTR(OFDESID,1,1)<>''M'' ORDER BY OFDESID';
   DM1.cdsOfdes.Close;
   DM1.cdsOfdes.DataRequest(xSQL);
   DM1.cdsOfdes.Open;
   DtpFecOpe.Date := DM1.FechaSys;
   TNumericField(cdsIngresos.fieldbyname('IMPORTE')).DisplayFormat := '###,###,###.#0';
   TNumericField(cdsEgresos.fieldbyname('IMPORTE')).DisplayFormat := '###,###,###.#0';
End;

Procedure TfMovCaja.DBLkOfiDesChange(Sender: TObject);
Begin
   If DM1.cdsOfdes.Locate('OFDESID', VarArrayof([DBLkOfiDes.Text]), []) Then
   Begin
      EdtOfiDes.Text := DM1.cdsOfdes.fieldbyname('OFDESNOM').AsString;
   End
   Else
   Begin
      If Length(DBLkOfiDes.Text) <> 2 Then
      Begin
         Beep;
         EdtOfiDes.Text := '';
      End;
   End;
End;

Procedure TfMovCaja.EdtOfiDesChange(Sender: TObject);
Begin
   CargarCajeros();
End;

Procedure TfMovCaja.CargarCajeros();
Var
   xSQL: String;
Begin
   xSQL := 'SELECT A.USUARIO USERID '
         + '  FROM CAJ_CON_APE_CIE A '
         + ' WHERE A.OFDESID = ' + QuotedStr(DBLkOfiDes.Text) + ' '
         + '   AND TRUNC(A.FECTRANS) = ' + QuotedStr(DtpFecOpe.Text);

   DM1.cdsCtasBco.Close;
   DM1.cdsCtasBco.DataRequest(xSQL);
   DM1.cdsCtasBco.Open;
   
// Inicio: DPP_201204_CAJ
   DBLUsuarios.LookupTable := Dm1.cdsCtasBco;
// Final: DPP_201204_CAJ

   If DM1.cdsCtasBco.RecordCount > 0 Then
      DBLUsuarios.Enabled := True
   Else
      DBLUsuarios.Enabled := False;

   if cdsIngresos.Active=true then cdsIngresos.EmptyDataSet;
   dtgIng.ColumnByName('IMPORTE').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgIng.RefreshDisplay;

   if cdsEgresos.Active=true then cdsEgresos.EmptyDataSet;
   dtgEgr.ColumnByName('IMPORTE').FooterValue := FloatToStrF(0, ffNumber, 20, 2);
   dtgEgr.RefreshDisplay;

   lblImporte.Caption := 'S/. ' + DM1.FormatoNumeros(FloatToStr(0));
End;

Procedure TfMovCaja.DtpFecOpeChange(Sender: TObject);
Begin
   CargarCajeros();
End;

End.

