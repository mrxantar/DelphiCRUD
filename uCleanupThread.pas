unit uCleanupThread;

interface

uses
  System.Classes, System.SysUtils, FireDAC.Comp.Client, FireDAC.Phys.SQLite;

type
  TCleanupThread = class(TThread)
  private
    FDatabasePath: string;
    FInterval: Integer;
  protected
    procedure Execute; override;
  public
    constructor Create(const ADatabasePath: string; AInterval: Integer);
  end;

implementation

constructor TCleanupThread.Create(const ADatabasePath: string; AInterval: Integer);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FDatabasePath := ADatabasePath;
  FInterval := AInterval;
end;

procedure TCleanupThread.Execute;
var
  Conn: TFDConnection;
begin
  // Создаём НОВОЕ соединение для потока (FireDAC не потокобезопасен!)
  Conn := TFDConnection.Create(nil);
  try
    Conn.Params.Clear;
    Conn.Params.Add('DriverID=SQLite');
    Conn.Params.Add('Database=' + FDatabasePath);
    Conn.LoginPrompt := False;
    Conn.Connected := True;

    while not Terminated do
    begin
      Sleep(FInterval);
      if Terminated then Break;

      try
        Conn.ExecSQL('DELETE FROM Taxis WHERE IsActive = 0 OR IsActive IS NULL');
      except
        // Игнорируем ошибки в фоне
      end;
    end;
  finally
    Conn.Free;
  end;
end;

end.
