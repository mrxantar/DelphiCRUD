object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1058#1077#1089#1090#1086#1074#1099#1081' CRUD'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  DesignSize = (
    624
    441)
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 24
    Width = 624
    Height = 417
    ActivePage = tabTaxis
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    OnChange = PageControl1Change
    object tabCars: TTabSheet
      Caption = #1052#1072#1096#1080#1085#1099
      object DBGridCars: TDBGrid
        Left = 0
        Top = 0
        Width = 616
        Height = 387
        Align = alClient
        DataSource = DataModule2.dsCars
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
    object tabDrivers: TTabSheet
      Caption = #1042#1086#1076#1080#1090#1077#1083#1080
      ImageIndex = 1
      object DBGridDrivers: TDBGrid
        Left = 0
        Top = 0
        Width = 616
        Height = 387
        Align = alClient
        DataSource = DataModule2.dsDrivers
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
    object tabTaxis: TTabSheet
      Caption = #1069#1082#1080#1087#1072#1078#1080
      ImageIndex = 2
      object DBGridTaxis: TDBGrid
        Left = 0
        Top = 0
        Width = 616
        Height = 387
        Align = alClient
        DataSource = DataModule2.dsTaxis
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
  end
  object btnCreate: TButton
    Left = 0
    Top = 0
    Width = 75
    Height = 25
    Caption = #1044#1086#1073#1072#1074#1080#1090#1100
    TabOrder = 1
    OnClick = btnCreateClick
  end
  object btnRedact: TButton
    Left = 76
    Top = 0
    Width = 89
    Height = 25
    Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1090#1100
    TabOrder = 2
    OnClick = btnRedactClick
  end
  object btnUpdate: TButton
    Left = 166
    Top = 0
    Width = 75
    Height = 25
    Caption = #1054#1073#1085#1086#1074#1080#1090#1100
    TabOrder = 3
    OnClick = btnUpdateClick
  end
  object btnDelete: TButton
    Left = 242
    Top = 0
    Width = 75
    Height = 25
    Caption = #1059#1076#1072#1083#1080#1090#1100
    TabOrder = 4
    OnClick = btnDeleteClick
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 500
    Top = 114
  end
end
