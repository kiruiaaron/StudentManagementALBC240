page 51523044 "Receipt - Other"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = Receipt;
    SourceTableView = WHERE(Posted = FILTER(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Student No."; Rec."Student No.")
                {
                }
                field("Receipt No."; Rec."Receipt No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                }
                field("Student Name"; Rec."Student Name")
                {
                }
                field("Bank Slip Date"; Rec."Bank Slip Date")
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field("Campus Code"; Rec."Campus Code")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Posted; Rec.Posted)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
        area(processing)
        {
        }
    }

    var
        PenaltyCharge: Record "Student Charges";
        ChargesPen: Record Charge;
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects.";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        ReceiptItems2: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        TotalApplied: Decimal;
        Sems: Record Semester;
        DueDate: Date;
        Cust: Record Customer;
        CustPostGroup: Record 92;
        window: Dialog;
        // GLPosting: Codeunit 12;
        Receipts: Record Receipt;
        CReg: Record "Course Registration";
        CustLedg: Record "Cust. Ledger Entry";
        LastRegNo: Code[20];
        Cust1: Record Customer;
        DIM1: Code[20];
        CrseReg: Record "Course Registration";
        Prg: Record Programme;
        PrgPen: Record Programme;
        OverPaid: Boolean;
        LastReceiptNo: Code[20];
        "No.Series": Record 309;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        LineNo: Integer;
        GrnLine: Record "Gen. Journal Line";
        ClassAllowance: Record "Students Class Allowed Period";
        
        "Amount to payEnable": Boolean;
        
        "Cheque NoEnable": Boolean;
        
        "Drawer NameEnable": Boolean;
        
        "Bank No.Enable": Boolean;
        
        "Bank Slip DateEnable": Boolean;
        
        "Applies to Doc NoEnable": Boolean;
        
        "Apply to OverpaymentEnable": Boolean;
        
        "CDF AccountEnable": Boolean;
        
        "CDF DescriptionEnable": Boolean;
        
        ApplicationEnable: Boolean;
        
        "Unref. Entry No.Enable": Boolean;
        
        "Staff Invoice No.Enable": Boolean;
        
        "Staff DescriptionEnable": Boolean;
        
        "Payment ByEnable": Boolean;
        BankName: Text[100];
        BankAcc: Record 270;
        BankRec: Record 270;

    procedure InsertClassAll(StudNo: Code[20]; FromD: Date; ToDate: Date)
    var
        LastClNo: Code[20];
    begin
        GenSetUp.GET;
        GenSetUp.TESTFIELD(GenSetUp."Class Allowance Nos");
        "No.Series".RESET;
        "No.Series".SETRANGE("No.Series"."Series Code", GenSetUp."Class Allowance Nos");
        IF "No.Series".FIND('-') THEN BEGIN
            LastClNo := INCSTR("No.Series"."Last No. Used");
            "No.Series"."Last No. Used" := LastClNo;
            "No.Series".MODIFY;
        END;

        ClassAllowance.INIT;
        ClassAllowance.Code := LastClNo;
        ClassAllowance."Student No" := StudNo;
        ClassAllowance.Date := TODAY;
        ClassAllowance."Allow From" := FromD;
        ClassAllowance."Allow To" := ToDate;
        ClassAllowance.Remarks := 'Full SEMESTER FEES';
        ClassAllowance.Posted := TRUE;
        ClassAllowance."Posted By" := USERID;
        ClassAllowance."Posting Date" := TODAY;
        ClassAllowance."No. Series" := GenSetUp."Class Allowance Nos";
        ClassAllowance.INSERT;
    end;
}

