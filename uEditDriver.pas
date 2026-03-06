unit uEditDriver;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, FireDAC.Comp.Client;

type
  TFormEditDriver = class(TForm)
    edtFullName: TEdit;
    edtLicenseNumber: TEdit;
    edtPhone: TEdit;
    edtExperience: TEdit;
    btnOk: TButton;
    btnCancel: TButton;
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FQuery: TFDQuery;
    FIsEdit: Boolean;
  public
    procedure InitForAdd(Query: TFDQuery);
    procedure InitForEdit(Query: TFDQuery; ID: Integer);
  end;

var
  FormEditDriver: TFormEditDriver;

implementation

{$R *.dfm}

procedure TFormEditDriver.InitForAdd(Query: TFDQuery);
begin
  FQuery := Query;
  FIsEdit := False;
  Caption := 'Добавление водителя';
  edtFullName.Text := '';
  edtLicenseNumber.Text := '';
  edtPhone.Text := '';
  edtExperience.Text := '';
end;

procedure TFormEditDriver.InitForEdit(Query: TFDQuery; ID: Integer);
begin
  FQuery := Query;
  FIsEdit := True;
  Caption := 'Редактирование водителя';
  if Query.Locate('ID', ID, []) then
  begin
    edtFullName.Text := Query.FieldByName('FullName').AsString;
    edtLicenseNumber.Text := Query.FieldByName('LicenseNumber').AsString;
    edtPhone.Text := Query.FieldByName('Phone').AsString;
    edtExperience.Text := Query.FieldByName('Experience').AsString;
  end;
end;

procedure TFormEditDriver.FormShow(Sender: TObject);
begin
  edtFullName.SetFocus;
end;

procedure TFormEditDriver.btnOkClick(Sender: TObject);
begin
  if Trim(edtFullName.Text) = '' then
  begin
    ShowMessage('Введите ФИО водителя');
    edtFullName.SetFocus;
    Exit;
  end;
  if Trim(edtLicenseNumber.Text) = '' then
  begin
    ShowMessage('Введите номер прав');
    edtLicenseNumber.SetFocus;
    Exit;
  end;
  ModalResult := mrOk;
end;

end.
