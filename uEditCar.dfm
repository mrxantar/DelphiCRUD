object FormEditCar: TFormEditCar
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'FormEditCar'
  ClientHeight = 166
  ClientWidth = 176
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  DesignSize = (
    176
    166)
  TextHeight = 15
  object edtModel: TEdit
    Left = 0
    Top = 8
    Width = 171
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
    TextHint = #1052#1086#1076#1077#1083#1100' '#1084#1072#1096#1080#1085#1099
  end
  object edtNumber: TEdit
    Left = 0
    Top = 37
    Width = 171
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 1
    TextHint = #1043#1086#1089' '#1085#1086#1084#1077#1088
  end
  object edtColor: TEdit
    Left = 0
    Top = 66
    Width = 171
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 2
    TextHint = #1062#1074#1077#1090
  end
  object edtYear: TEdit
    Left = 0
    Top = 95
    Width = 171
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    NumbersOnly = True
    TabOrder = 3
    TextHint = #1043#1086#1076' '#1074#1099#1087#1091#1089#1082#1072
  end
  object btnOk: TButton
    Left = 0
    Top = 136
    Width = 75
    Height = 25
    Caption = #1054#1050
    ModalResult = 1
    TabOrder = 4
    OnClick = btnOkClick
  end
  object btnCancel: TButton
    Left = 96
    Top = 136
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    ModalResult = 2
    TabOrder = 5
  end
end
