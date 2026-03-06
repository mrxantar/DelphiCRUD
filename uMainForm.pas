unit uMainForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, uDataModule, Math, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    tabCars: TTabSheet;
    tabDrivers: TTabSheet;
    tabTaxis: TTabSheet;
    DBGridCars: TDBGrid;
    DBGridDrivers: TDBGrid;
    DBGridTaxis: TDBGrid;
    btnCreate: TButton;
    btnRedact: TButton;
    btnUpdate: TButton;
    btnDelete: TButton;
    Timer1: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure btnCreateClick(Sender: TObject);
    procedure btnRedactClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
  private
    procedure AutoFitGridColumns(Grid: TDBGrid);
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.AutoFitGridColumns(Grid: TDBGrid);
var
  i, j, MaxWidth, CellWidth: Integer;
  Bookmark: TBookmark;
  DS: TDataSet;
begin
  DS := Grid.DataSource.DataSet;
  if not Assigned(DS) then Exit;

  for i := 0 to Grid.Columns.Count - 1 do
  begin
    MaxWidth := Grid.Canvas.TextWidth(Grid.Columns[i].Title.Caption) + 20;
    if DS.RecordCount > 0 then
    begin
      Bookmark := DS.GetBookmark;
      try
        DS.First;
        for j := 0 to Min(9, DS.RecordCount - 1) do
        begin
          CellWidth := Grid.Canvas.TextWidth(Grid.Columns[i].Field.AsString) + 20;
          if CellWidth > MaxWidth then
            MaxWidth := CellWidth;
          DS.Next;
        end;
        DS.GotoBookmark(Bookmark);
      finally
        DS.FreeBookmark(Bookmark);
      end;
    end;
    if MaxWidth < 50 then MaxWidth := 50;
    if MaxWidth > 300 then MaxWidth := 300;
    Grid.Columns[i].Width := MaxWidth;
  end;
end;

procedure TForm1.btnCreateClick(Sender: TObject);
begin
  case PageControl1.ActivePageIndex of
    0: DataModule2.AddCar;
    1: DataModule2.AddDriver;
    2: DataModule2.AddTaxi;
  end;
end;

procedure TForm1.btnDeleteClick(Sender: TObject);
begin
  case PageControl1.ActivePageIndex of
    0: DataModule2.DeleteCar;
    1: DataModule2.DeleteDriver;
    2: DataModule2.DeleteTaxi;
  end;
end;

procedure TForm1.btnRedactClick(Sender: TObject);
begin
  case PageControl1.ActivePageIndex of
    0: DataModule2.EditCar;
    1: DataModule2.EditDriver;
    2: DataModule2.EditTaxi;
  end;
end;

procedure TForm1.btnUpdateClick(Sender: TObject);
begin
  DataModule2.LoadData;
  AutoFitGridColumns(DBGridCars);
  AutoFitGridColumns(DBGridDrivers);
  AutoFitGridColumns(DBGridTaxis);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  DataModule2.InitializeDatabase;
  DataModule2.LoadData;
  DataModule2.StartCleanupThread;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  DataModule2.StopCleanupThread;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  AutoFitGridColumns(DBGridCars);
  AutoFitGridColumns(DBGridDrivers);
  AutoFitGridColumns(DBGridTaxis);
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  case PageControl1.ActivePageIndex of
    0:
    begin
      DataModule2.FDQueryCars.Refresh;
      AutoFitGridColumns(DBGridCars);
    end;
    1:
    begin
      DataModule2.FDQueryDrivers.Refresh;
      AutoFitGridColumns(DBGridDrivers);
    end;
    2:
    begin
      DataModule2.FDQueryTaxis.Refresh;
      AutoFitGridColumns(DBGridTaxis);
    end;
  end;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  // Таймер оставлен для совместимости, но основную очистку делает поток
  if PageControl1.ActivePage = tabTaxis then
  begin
    DataModule2.FDQueryTaxis.Refresh;
  end;
end;

end.
