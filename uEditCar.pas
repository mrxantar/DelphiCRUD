unit uEditCar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Comp.Client;

type
  TFormEditCar = class(TForm)
    edtModel: TEdit;
    edtNumber: TEdit;
    edtColor: TEdit;
    edtYear: TEdit;
    btnOk: TButton;
    btnCancel: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  private
    FQuery: TFDQuery;
    FIsEdit: Boolean;
  public
    procedure InitForAdd(Query: TFDQuery);
    procedure InitForEdit(Query: TFDQuery; ID: Integer);
  end;

var
  FormEditCar: TFormEditCar;

implementation

{$R *.dfm}

procedure TFormEditCar.InitForAdd(Query: TFDQuery);
begin
  FQuery := Query;
  FIsEdit := False;
  Caption := 'Добавление машины';
  edtModel.Text := '';
  edtNumber.Text := '';
  edtColor.Text := '';
  edtYear.Text := '';
end;

procedure TFormEditCar.InitForEdit(Query: TFDQuery; ID: Integer);
begin
  FQuery := Query;
  FIsEdit := True;
  Caption := 'Редактирование машины';
  // Locate может быть медленным на больших данных, но для теста ок
  if Query.Locate('ID', ID, []) then
  begin
    edtModel.Text := Query.FieldByName('Model').AsString;
    edtNumber.Text := Query.FieldByName('Number').AsString;
    edtColor.Text := Query.FieldByName('Color').AsString;
    edtYear.Text := Query.FieldByName('Year').AsString;
  end;
end;

procedure TFormEditCar.FormShow(Sender: TObject);
begin
  edtModel.SetFocus;
end;

procedure TFormEditCar.btnOkClick(Sender: TObject);
begin
  if Trim(edtModel.Text) = '' then
  begin
    ShowMessage('Введите модель автомобиля');
    edtModel.SetFocus;
    Exit;
  end;
  if Trim(edtNumber.Text) = '' then
  begin
    ShowMessage('Введите гос номер');
    edtNumber.SetFocus;
    Exit;
  end;
  ModalResult := mrOk;
end;

end.
