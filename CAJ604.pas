Unit CAJ604;

// Inicio Uso Estándares:   01/08/2011
// Unidad               :   CAJ604
// Formulario           :   fAperCaja
// Autor                :   Área de Desarrollo
// Objetivo             :   Apertura de Operaciones de Caja

// Actualizaciones      :
// HPP_00020_CAJ   SAR2008JC008   DAD-JD-2009-005
// HPP_200901_CAJ
////////////////////////////////////////////////////////////////////
// HPP_200903_CAJ - JCARBONEL                                     //
// los cambios indicados como HPP_200903_CAJ (HPP_200901_CAJ)     //
// es para reestablecer los cambios asignados en HPP_200901_CAJ   //
// se omitió por error en HPP_200902_CAJ                          //
////////////////////////////////////////////////////////////////////
// HPC_201108_CAJ    HPP_201111_CAJ       09/11/2011
// HPC_201115_CAJ    HPP_201112_CAJ    se agregó ingresos y egresos de FSC al saldo
// HPC_201116_CAJ    19/12/2011 se ajusta qry de Saldo, se añade control transaccional
// HPP_201114_CAJ    : Se realiza el pase a producción a partir del pase HPC_201116_CAJ
// HPC_201201_CAJ    SAR-2011000538  O.AT:2011000755   26/12/2012     Ingreso de Sobrante y Faltante Físico
// DPP_201202_CAJ    : Se realiza el pase a producción a partir del pase HPC_201201_CAJ
// HPC_201406_CAJ    : No permitir aperturar caja, si existen dias anteriores sin cerrar
// SPP_201404_CAJ    : Se realiza el pase a producción a partir del pase HPC_201406_CAJ
// HPC_201704_CAJ    : Modificar opción movimientos de caja por nuevo concepto de egreso en proceso de conciliación de caja
// HPC_201903_CAJ    : Modificar el Saldo en la Apertura de caja por Concepto de Redondeo
// CAJ_202401_HPC    : Se adicionó al Saldo el REDONDEO y COMISION para la generación de ingreso a boveda en la apertura
// HPC_202504_CAJ    : Se modifica la busqueda en la tabla de cierre de caja. Se cambia de Fecha de transacción a fecha de registro.
//                     Se añaden datos del último cierre de caja del mimo origen de operaciones.

Interface

Uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, StdCtrls, Buttons, ExtCtrls;

Type
   TfAperCaja = Class(TForm)
      Timer1: TTimer;
      GroupBox1: TGroupBox;
      BitGrabar: TBitBtn;
      BitSalir: TBitBtn;
      lblHorario: TLabel;
      lblFecha: TLabel;
      lblOrigen: TLabel;
      Label2: TLabel;
      lblCajero: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label4: TLabel;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lblusuacierre: TLabel;
    lblfechacierre: TLabel;
    lblmontocierre: TLabel;
      Procedure BitSalirClick(Sender: TObject);
      Procedure Timer1Timer(Sender: TObject);
      Procedure BitGrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
   Private
    { Private declarations }
   Public
    { Public declarations }
   End;

Var
   fAperCaja: TfAperCaja;

Implementation



Uses CAJDM1;

{$R *.dfm}

Procedure TfAperCaja.BitSalirClick(Sender: TObject);
Begin
   Close;
End;

Procedure TfAperCaja.Timer1Timer(Sender: TObject);
Begin
   lblHorario.Caption := DM1.HoraSys;
End;

Procedure TfAperCaja.BitGrabarClick(Sender: TObject);
Var
   xSQL: String;
// Inicio: HPP_201114_CAJ
//   nSaldo : Double;
   nSaldo : Currency;
   nRedondeo: Currency; //MMUCHA
// Fin: HPP_201114_CAJ
Begin
   BitGrabar.Enabled := False;
   Screen.Cursor := crHourGlass;

   If DM1.VerificaCierre(DateToStr(DM1.FechaSys), DM1.xOfiDes) = False Then
   Begin
      Screen.Cursor := crDefault;
      MessageDlg('NO SE REALIZÓ EL CIERRE DE CAJA, PARA EL DIA DE ATENCION '+DM1.sFechaSinCerrar+'!!! ',
      mtError, [mbYes], 0);
      Exit;
   End;

   Try
      If Length(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario)
          + ' AND OFDESID =' + QuotedStr(Trim(DM1.xOfiDes))
          + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)),
            'CAJ_CON_APE_CIE', 'FAPERTURA'))) = 0 Then
      Begin
         DM1.DCOM1.AppServer.SolStartTransaction;
         Try
            xSQL := 'INSERT INTO DB2ADMIN.CAJ_CON_APE_CIE(OFDESID,USUARIO,FECTRANS,FAPERTURA,FCIERRE)'
            +' VALUES('+QuotedStr(DM1.xOfiDes)+','+ QuotedStr(DM1.wUsuario)+','+QuotedStr(DateToStr(DM1.FechaSys))+',SYSDATE,NULL)';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            lblFecha.Font.Color := clGreen;
            lblFecha.Caption := Copy(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario)
                  + ' AND OFDESID =' + QuotedStr(Trim(DM1.xOfiDes))
                  + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)),
                    'CAJ_CON_APE_CIE', 'FAPERTURA')), 1, 10);
            lblHorario.Font.Color := clGreen;
            lblHorario.Caption := Copy(Trim(DM1.CrgDescrip('USUARIO=' + QuotedStr(DM1.wUsuario)
                  + ' AND OFDESID =' + QuotedStr(Trim(DM1.xOfiDes))
                  + ' AND FECTRANS=' + QuotedStr(DateToStr(DM1.FechaSys)),
                    'CAJ_CON_APE_CIE', 'FAPERTURA')), 11, 10);
            nSaldo := 0;
            xSQL := 'SELECT '
                 +  '  (    NVL(SUM(MONASIGN_BOV),0) '
                 +  '     + NVL(SUM(MONASIGN_REM),0) '
                 +  '     + NVL(SUM(MONCUOT),0) '
                 +  '     + NVL(SUM(MONAPOR),0) '
                 +  '     + NVL(SUM(MONSER),0) '
                 +  '     + NVL(SUM(MONDEVFSC),0) '
                 +  '     + NVL(SUM(INGSOB), 0) '
                 +  '   ) '
                 +  '- (    NVL(SUM(MONDEPCTA),0) '
                 +  '     + NVL(SUM(MONDESEM),0) '
                 +  '     + NVL(SUM(MONDEVOL),0) '
                 +  '     + NVL(SUM(MONDEVAPO),0) '
                 +  '     + NVL(SUM(MONMOVI),0) '
                 +  '     + NVL(SUM(MONOTROS),0) '
                 +  '     + NVL(SUM(DEPEFE),0) '
                 +  '     + NVL(SUM(DEPREM),0) '
                 +  '     + NVL(SUM(MONDEVEXCFSC),0) '
                 +  '     + NVL(SUM(EGRFAL),0) '
                 +  '     + NVL(SUM(DEVBOV),0) '
                 +  '     + NVL(SUM(MONDEPBNGF),0) '
                 +  '     + NVL(SUM(MONREDREC),0) '
                 +  '     + NVL(SUM(REDONDEO),0) '
                 +  '     + NVL(SUM(COMISION),0) '
                 +  '   ) '
                 +  'SALDO, '
                 +  'NVL(SUM(MONSERDOL),0) MONSERDOL, '
                 +  'NVL(SUM(REDONDEO),0) REDONDEO '
                 +' FROM DB2ADMIN.CAJA902 A'
                 +' WHERE'
                 // Inicio: HPC_202504_CAJ
                 // Se modifica la busqueda. Se cambia de Fecha de transacción a fecha de registro
                 // + '  FECTRANS = (select MAX( FECTRANS) '
                 +' FECREG = (SELECT MAX(FECREG) FROM DB2ADMIN.CAJA902 WHERE OFDESID = '+QuotedStr(DM1.xOfiDes)+')'
                 // Fin: HPC_202504_CAJ
                 +' AND OFDESID = '+QuotedStr(Trim(DM1.xOfiDes))
                 +' GROUP BY USUARIO, FECTRANS, OFDESID';
                 // Fin: DPP_201202_CAJ

            DM1.cdsCEdu.Close;
            DM1.cdsCEdu.DataRequest(xSQL);
            DM1.cdsCEdu.Open;

            nSaldo    := DM1.cdsCEdu.FieldByname('SALDO').AsCurrency;
            nRedondeo := DM1.cdsCEdu.FieldByname('REDONDEO').AsCurrency;

            DM1.cdsCEdu.Close;

            xSQL := 'INSERT INTO DB2ADMIN.CAJA900(USUARIO,FECTRANS,MONASIGN,HREG,OFDESID,TIP_ASIGN_ID)'
            +' VALUES('+QuotedStr(DM1.wUsuario)+','+QuotedStr(DateToStr(DM1.FechaSys))+ ','+CurrToStr(nSaldo)+','+QuotedStr(COPY(DM1.HoraSys,1,9))
            +','+QuotedStr(Trim(DM1.xOfiDes))+','+QuotedStr('BOV')+')';
            DM1.DCOM1.AppServer.EjecutaSql(xSQL);
            DM1.DCOM1.AppServer.SolCommit;
            Screen.Cursor := crDefault;
            showmessage('Caja Aperturada');
         Except
            DM1.DCOM1.AppServer.SolRollBack;
            showmessage('No se pudo terminar la Operación. Por favor comuniquese con Sistemas.!');
         End;
      End
      Else
      Begin // ya se abrio caja
         showmessage('La caja ya está abierta para el día de hoy');
      End;
      Timer1.Enabled := False;
   Except
      BitGrabar.Enabled := True;
   End;
   Screen.Cursor := crDefault;
End;

procedure TfAperCaja.FormActivate(Sender: TObject);
Var xSql:String;
begin
   // Inicio: HPC_202504_CAJ
   // Se añaden datos del último cierre de caja del mimo origen de operaciones.
   xSql := 'SELECT USUARIO, FECTRANS, FECREG, OFDESID,'
   +' (NVL(SUM(MONASIGN_BOV),0)+NVL(SUM(MONASIGN_REM),0)+NVL(SUM(MONCUOT),0)+NVL(SUM(MONAPOR),0)+NVL(SUM(MONSER),0)+NVL(SUM(MONDEVFSC),0)+NVL(SUM(INGSOB), 0))'
   +' - (NVL(SUM(MONDEPCTA),0)+NVL(SUM(MONDESEM),0)+NVL(SUM(MONDEVOL),0)+NVL(SUM(MONDEVAPO),0)+NVL(SUM(MONMOVI),0)+NVL(SUM(MONOTROS),0)+NVL(SUM(DEPEFE),0)'
   +' +NVL(SUM(DEPREM),0)+NVL(SUM(MONDEVEXCFSC),0)+NVL(SUM(EGRFAL),0)+NVL(SUM(DEVBOV),0)+NVL(SUM(MONDEPBNGF),0)+NVL(SUM(MONREDREC),0)+NVL(SUM(REDONDEO),0)'
   +' +NVL(SUM(COMISION),0)) SALDO, NVL(SUM(MONSERDOL),0) MONSERDOL, NVL(SUM(REDONDEO),0) REDONDEO'
   +' FROM DB2ADMIN.CAJA902'
   +' WHERE FECREG = (SELECT MAX(FECREG) FROM DB2ADMIN.CAJA902 WHERE OFDESID = '+QuotedStr(DM1.xOfiDes)+')'
   +' AND OFDESID = '+QuotedStr(DM1.xOfiDes)
   +' GROUP BY USUARIO, FECTRANS, FECREG, OFDESID';
   DM1.cdsQry2.Close;
   DM1.cdsQry2.DataRequest(xSql);
   DM1.cdsQry2.Open;
   lblusuacierre.Caption  := Trim(DM1.CrgDescrip('USERID='+QuotedStr(Trim(DM1.cdsQry2.FieldByName('USUARIO').AsString)),'TGE006','USERNOM'));
   lblfechacierre.Caption := DM1.cdsQry2.FieldByName('FECREG').AsString;
   lblmontocierre.Caption := 'S/ '+ FloatToStrF(DM1.cdsQry2.FieldByName('SALDO').AsFloat , ffNumber, 12,2);
   // Fin: HPC_202504_CAJ

end;

End.
