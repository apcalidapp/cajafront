unit CAJ112;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, wwdblook, Wwdbdlg, Buttons, Mask, ExtCtrls;

type
  TfManConAgr = class(TForm)
    bbtnCerrar: TBitBtn;
    BitGrabar: TBitBtn;
    Label17: TLabel;
    edCptoId: TEdit;
    Label18: TLabel;
    edCptoDes: TEdit;
    Label19: TLabel;
    edCptoAbr: TEdit;
    rgCptoInEg: TRadioGroup;
    chbxActivo: TCheckBox;
    gbImporte: TGroupBox;
    chbxImpFijo: TCheckBox;
    gbCuentaContable: TGroupBox;
    dblcdCtaId: TwwDBLookupComboDlg;
    meCtaDes: TMaskEdit;
    meImporte: TMaskEdit;
    Label1: TLabel;
    dblcdMonedaId: TwwDBLookupComboDlg;
    meMonedaDes: TMaskEdit;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure BitGrabarClick(Sender: TObject);
    procedure dblcdMonedaIdExit(Sender: TObject);
    procedure dblcdCtaIdExit(Sender: TObject);
    procedure meImporteKeyPress(Sender: TObject; var Key: Char);
    procedure meImporteExit(Sender: TObject);
    procedure dblcdMonedaIdChange(Sender: TObject);
    procedure chbxImpFijoClick(Sender: TObject);
  private
    procedure llenaforma;
    function validadatos: Boolean;
    { Private declarations }
  public
    xTipo:string;
  end;

var
  fManConAgr: TfManConAgr;

implementation

uses CAJDM1, CAJ111, DB;

{$R *.dfm}


(******************************************************************************)
procedure TfManConAgr.BitGrabarClick(Sender: TObject);
Var xCenDir, xSQL, xcbseceta, xcbtipman, xcbpiso:String;
  function existeConcepto(ICpto:string):boolean;
  var xSQL:string;
  begin
     xSQL:='SELECT COUNT(*) CANT FROM CAJA201 WHERE CPTOID ='+QuotedStr(ICpto);
     DM1.cdsQry5.Close;
     DM1.cdsQry5.DataRequest(xSQL);
     DM1.cdsQry5.Open;
     result:=(DM1.cdsQry5.fieldByName('CANT').value>0);
  end;
begin
 If validadatos Then
 begin
     if xTipo='EDIT' then
       begin
         If MessageDlg('Desea actualizar el Concepto?' ,  mtConfirmation, [mbYes, mbNo], 0) = mrYes  then
         begin
             try
               xSql := 'UPDATE CAJA201 '
                      +'   SET CPTODES='+QuotedStr(trim(edCptoDes.Text))+','
                      +'       CPTOABR='+QuotedStr(trim(edCptoAbr.Text))+', ';

                       case rgCptoInEg.ItemIndex of
                            0 : xSql:=xSql+' CPTOIS=''I'', ';
                            1 : xSql:=xSql+' CPTOIS=''E'', ';
                       end;
                       if trim(dblcdMonedaId.Text)<>'' then
                         begin
                            if chbxImpFijo.Checked then
                               xSql:=xSql+' IMPFIJO=''S'', '
                            else
                               xSql:=xSql+' IMPFIJO=''N'', ';
                            if Trim(meImporte.Text)<>'' then
                               xSql:=xSql+' IMPORTE='+FloatToStr(DM1.Valores(Trim(meImporte.Text)))+',';
                               xSql:=xSql+' TMONID='+QuotedStr(trim(dblcdMonedaId.Text))+',';
                         end;
                       if chbxActivo.Checked then
                           xSql:=xSql+' ACTIVO=''S'', '
                       else
                           xSql:=xSql+' ACTIVO=''N'', ';
               xSql:=xSql+'       CUENTAID='+QuotedStr(trim(dblcdCtaId.Text))
                         +' WHERE CPTOID ='+QuotedStr(trim(edCptoId.Text));
               DM1.DCOM1.AppServer.EjecutaSql(xSql);
               showmessage(' Registro actualizado ');
               ModalResult:=mrOK;
               exit;
             except
               showmessage('Ocurrió algun error, Por favor vuelva a intentarlo');
             end;
         end;
       end
     else
       begin
          if not existeConcepto(trim(edCptoId.Text)) then
            begin
              try
                xSql := 'INSERT INTO CAJA201( '
                       +'      CPTOID,CPTODES,CPTOABR, '
                       +'      CPTOIS,';
                if trim(dblcdMonedaId.Text)<>'' then
                   xSql :=xSql+'  IMPFIJO,IMPORTE,TMONID, ';

                xSql :=xSql+'  ACTIVO,CUENTAID) '
                       +' VALUES('
                       +   QuotedStr(trim(edCptoId.Text))+','+QuotedStr(trim(edCptoDes.Text))+','+QuotedStr(trim(edCptoAbr.Text))+',';
                        case rgCptoInEg.ItemIndex of
                            0 : xSql:=xSql+' ''I'', ';
                            1 : xSql:=xSql+' ''E'', ';
                        end;

                       if trim(dblcdMonedaId.Text)<>'' then
                         begin
                            if chbxImpFijo.Checked then
                               xSql:=xSql+' ''S'', '
                            else
                               xSql:=xSql+' ''N'', ';
                            xSql:=xSql+  FloatToStr(DM1.Valores(Trim(meImporte.Text)))+','
                                      +  QuotedStr(trim(dblcdMonedaId.Text))+',';
                         end;

                        if chbxActivo.Checked then
                           xSql:=xSql+' ''S'', '
                        else
                           xSql:=xSql+' ''N'', ';
                xSql:=xSql+  QuotedStr(trim(dblcdCtaId.Text))
                       +')';
                DM1.DCOM1.AppServer.EjecutaSql(xSql);
                showmessage(' Se agregó el registro con éxito.');
                ModalResult:=mrOK;
                exit;
              except
                showmessage('Ocurrió algun error, Por favor vuelva a intentarlo');
              end;
            end
          else
            showmessage('Ya existe el concepto : '+ edCptoId.Text);
       end;
 end;
end;

(******************************************************************************)
procedure TfManConAgr.FormCreate(Sender: TObject);
var xSql:string;
begin
  xSql := 'SELECT TMONID,TMONDES FROM TGE103 WHERE TMON_LOC IN (''L'',''E'')';
  DM1.cdsQry3.Close;
  DM1.cdsQry3.DataRequest(xSql);
  DM1.cdsQry3.Open;
  dblcdMonedaId.Selected.Clear;
  dblcdMonedaId.Selected.Add('TMONID'#9'6'#9'Código');
  dblcdMonedaId.Selected.Add('TMONDES'#9'12'#9'Descripción');
  dblcdMonedaId.LookupTable:=DM1.cdsQry3;

  xSql := 'SELECT CUENTAID,CTADES,NVL(CTAACT,''S'') CTAACT, '
         +'       NVL(CTA_MOV,''N'') CTA_MOV '
         +'  FROM TGE202 '
         +' WHERE CIAID = ''01'' '
         +'   AND NVL(CTAACT, ''N'') = ''S'' ';
  DM1.cdsQry4.Close;
  DM1.cdsQry4.DataRequest(xSql);
  DM1.cdsQry4.Open;
  dblcdCtaId.Selected.Clear;
  dblcdCtaId.Selected.Add('CUENTAID'#9'10'#9'Código');
  dblcdCtaId.Selected.Add('CTADES'#9'25'#9'Descripción');
  //dblcdCtaId.Selected.Add('CTAACT'#9'10'#9'Activa');
  dblcdCtaId.Selected.Add('CTA_MOV'#9'10'#9'Movimiento');
  dblcdCtaId.LookupTable:=DM1.cdsQry4;

  xTipo:='ADD';
  chbxActivo.Checked:=True;
  dblcdMonedaId.OnExit(dblcdMonedaId);
  edCptoId.Focused;

end;
(******************************************************************************)
procedure TfManConAgr.FormActivate(Sender: TObject);
Var
   xSql:String;
begin
   if xTipo='EDIT' then llenaforma;
end;

(******************************************************************************)
procedure TfManConAgr.llenaforma;
Var xSql:String;
begin
   edCptoId.Enabled:=False;
   chbxActivo.Checked:=(DM1.cdsQry1.FieldByName('ACTIVO').AsString='S');
   edCptoId.Text:=DM1.cdsQry1.FieldByName('CPTOID').AsString;
   edCptoDes.Text:=DM1.cdsQry1.FieldByName('CPTODES').AsString;
   edCptoAbr.Text:=DM1.cdsQry1.FieldByName('CPTOABR').AsString;
   if DM1.cdsQry1.FieldByName('CPTOIS').IsNull then
      rgCptoInEg.ItemIndex:=-1
   else if DM1.cdsQry1.FieldByName('CPTOIS').AsString='I' then
      rgCptoInEg.ItemIndex:=0
   else if DM1.cdsQry1.FieldByName('CPTOIS').AsString='E' then
      rgCptoInEg.ItemIndex:=1;
   dblcdMonedaId.Text:=DM1.cdsQry1.FieldByName('TMONID').AsString;
   meImporte.Text:=DM1.cdsQry1.FieldByName('IMPORTE').AsString;
   meImporte.OnExit(meImporte);
   chbxImpFijo.Checked:=not (DM1.cdsQry1.FieldByName('IMPFIJO').IsNull or (DM1.cdsQry1.FieldByName('IMPFIJO').AsString='N'));
   dblcdCtaId.Text:=DM1.cdsQry1.FieldByName('CUENTAID').AsString;
   dblcdCtaId.OnExit(dblcdCtaId);
   edCptoDes.Focused;
End;

(******************************************************************************)
function TfManConAgr.validadatos: Boolean;
var xImporte:currency;
begin
  if Trim(edCptoId.Text)='' then
    begin
      showmessage('Ingrese el Concepto');
      edCptoId.SetFocus;
      Result := False;
      Exit;
    end;

  if Trim(edCptoDes.Text)='' then
    begin
      showmessage('Ingrese la Descripción del Concepto');
      edCptoDes.SetFocus;
      Result := False;
      Exit;
    end;

  if Trim(edCptoAbr.Text)='' then
    begin
      showmessage('Ingrese la Abreviatura del Concepto');
      edCptoAbr.SetFocus;
      Result := False;
      Exit;
    end;

  (*
  if Trim(dblcdMonedaId.Text)='' then
    begin
      showmessage('Seleccione la Moneda');
      dblcdMonedaId.SetFocus;
      Result := False;
      Exit;
    end;
  *)

  if Trim(dblcdMonedaId.Text)<>'' then
    begin
      try
        xImporte:=DM1.Valores(Trim(meImporte.Text));
      except
        showmessage('Ingrese un Importe Válido');
        meImporte.SetFocus;
        Result := False;
        exit;
      end;
    end;

  if Trim(dblcdCtaId.Text)='' then
    begin
      showmessage('Seleccione la Cuenta');
      dblcdCtaId.SetFocus;
      Result := False;
      Exit;
    end;
  Result := True;
End;

(******************************************************************************)
procedure TfManConAgr.dblcdMonedaIdExit(Sender: TObject);
begin
   if bbtnCerrar.Focused then exit;
   dblcdMonedaId.OnChange(dblcdMonedaId);
end;

(******************************************************************************)
procedure TfManConAgr.dblcdMonedaIdChange(Sender: TObject);
   procedure limpiarDxsMoneda();
   begin
      meMonedaDes.Text    := '';
      dblcdMonedaId.Text := '';
      meImporte.Text:='0';
      chbxImpFijo.Checked:=False;
      meImporte.Enabled:=False;
      chbxImpFijo.Enabled:=False;
      meImporte.Color:=$00E6E6E6;
   end;
begin
   If Length(trim(dblcdMonedaId.Text)) > 0 Then
   Begin
      If DM1.cdsQry3.Locate('TMONID',VarArrayof([dblcdMonedaId.text]),[]) Then
      Begin
         meMonedaDes.Text := DM1.cdsQry3.FieldByName('TMONDES').AsString;
         meImporte.Color:=clWindow;
         meImporte.Enabled:=True;
         chbxImpFijo.Enabled:=True;
         Exit;
      End
      Else
      Begin
         limpiarDxsMoneda();
         MessageDlg('Código de Moneda errado', mtError, [mbOk], 0);
         dblcdMonedaId.SetFocus;
         Exit;
      End;
   End
   Else
   Begin
      limpiarDxsMoneda();
      Exit;
   End;
end;

(******************************************************************************)
procedure TfManConAgr.dblcdCtaIdExit(Sender: TObject);
begin
  if bbtnCerrar.Focused then exit;
  If Length(trim(dblcdCtaId.Text)) > 0 Then
    Begin
      If DM1.cdsQry4.Locate('CUENTAID',VarArrayof([dblcdCtaId.text]),[]) Then
        Begin
          if ((DM1.cdsQry4.FieldByName('CTAACT').AsString ='S')
              and (DM1.cdsQry4.FieldByName('CTA_MOV').AsString ='S')) then
             meCtaDes.Text := DM1.cdsQry4.FieldByName('CTADES').AsString
          else
            begin
                if DM1.cdsQry4.FieldByName('CTAACT').AsString ='N' then
                   MessageDlg('La cuenta contable no esta Activa', mtError, [mbOk], 0);
                if DM1.cdsQry4.FieldByName('CTA_MOV').AsString ='N' then
                   MessageDlg('La cuenta contable no es de Movimiento', mtError, [mbOk], 0);
                meCtaDes.Text    := '';
                dblcdCtaId.Text := '';
                dblcdCtaId.SetFocus;
            end;
          Exit;
        End
      Else
        Begin
          meCtaDes.Text    := '';
          dblcdCtaId.Text := '';
          MessageDlg('Código de Cuenta Contable errado', mtError, [mbOk], 0);
          dblcdCtaId.SetFocus;
          Exit;
        End;
    End
  Else
    Begin
      dblcdCtaId.Text := '';
      meCtaDes.Text    := '';
      Exit;
    End;
end;

(******************************************************************************)
procedure TfManConAgr.FormKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = #13 then
  Begin
      Key := #0;
      Perform(WM_NEXTDLGCTL, 0, 0);
  End
end;

(******************************************************************************)
procedure TfManConAgr.meImporteKeyPress(Sender: TObject; var Key: Char);
begin
  If Key In [' ','A'..'Z','a'..'z','°','|','!','"','#','$','%','&','/','(',')','=','?','\','¡','¿','@','¨','´','*','+','~','~','[',']','{','}','^','`','<','>',';',',',':','''','-','_'] Then
     Key :=#0;
  OnKeyPress(Sender,Key);
end;

(******************************************************************************)
procedure TfManConAgr.meImporteExit(Sender: TObject);
begin
   meImporte.Text := DM1.FormatoNumeros(meImporte.Text)
end;

(******************************************************************************)

procedure TfManConAgr.chbxImpFijoClick(Sender: TObject);
begin
   if chbxImpFijo.Checked then
   begin
      
   end
end;

end.
