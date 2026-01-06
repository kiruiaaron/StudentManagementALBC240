
table 51523066 Receipt
{
    Permissions = TableData 21 = rm;

    fields
    {
        field(1; "Student No."; Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(2; "Receipt No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF "Receipt No." <> xRec."Receipt No." THEN BEGIN
                    GenSetup.GET;
                    NoSeriesMgt.TestManual(GenSetup."Receipt Nos.");
                    "No. Series" := '';
                END;
                IF "Receipt No." = '' THEN BEGIN
                    GenSetup.GET;
                    GenSetup.TESTFIELD(GenSetup."Receipt Nos.");
                    NoSeriesMgt.InitSeries(GenSetup."Receipt Nos.", xRec."No. Series", 0D, "Receipt No.", "No. Series");
                END;
            end;
        }
        field(3; Date; Date)
        {
        }
        field(4; "Payment Mode"; Option)
        {
            OptionCaption = ' ,Bank Slip,Cheque,Banker''s Cheque,Cash,Applies to Overpayment,PDQ,Unreferenced,Money Order,EFT CREDIT,Bursary,CDF,Sponsor,Mpesa';
            OptionMembers = " ","Bank Slip",Cheque,"Banker's Cheque",Cash,"Applies to Overpayment",PDQ,Unreferenced,"Money Order","EFT CREDIT",Bursary,CDF,Sponsor,Mpesa;
        }
        field(5; Amount; Decimal)
        {
        }
        field(6; "No. Series"; Code[20])
        {
        }
        field(7; "Payment By"; Text[150])
        {
        }
        field(8; "User ID"; Code[20])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(9; "Transaction Date"; Date)
        {
        }
        field(10; "Transaction Time"; Time)
        {
        }
        field(11; "Student Name"; Text[150])
        {
        }
        field(12; "KCA Rcpt No"; Code[30])
        {

            trigger OnValidate()
            begin
                Rcpt.RESET;
                Rcpt.SETCURRENTKEY(Rcpt."KCA Rcpt No");
                Rcpt.SETRANGE(Rcpt."KCA Rcpt No", "KCA Rcpt No");
                IF Rcpt.FIND('-') THEN BEGIN
                    REPEAT
                        IF "Receipt No." <> Rcpt."Receipt No." THEN
                            ERROR('KCA Receipt No. already exists.');

                    UNTIL Rcpt.NEXT = 0;
                END;
            end;
        }
        field(13; "Amount Applied"; Decimal)
        {
            CalcFormula = Sum("Receipt Items".Amount WHERE("Receipt No" = FIELD("Receipt No.")));
            FieldClass = FlowField;
        }
        field(14; "Un Posted"; Boolean)
        {
        }
        field(15; Posted; Boolean)
        {
        }
        field(16; Reversed; Boolean)
        {
        }
        field(17; "Auto Receipt"; Boolean)
        {
        }
        field(18; "Auto  Receipt Date"; Date)
        {
        }
        field(19; "Auto  Receipted"; Boolean)
        {
        }
        field(20; Unallocated; Boolean)
        {
        }
        field(21; "Bank Slip Date"; Date)
        {
        }
        field(22; "Bank Code"; Code[20])
        {
            TableRelation = "Bank Account"."No.";
        }
        field(23; Unreff; Boolean)
        {
        }
        field(24; "Unreff Transaction No"; Code[20])
        {
        }
        field(25; "Auto Reversed"; Boolean)
        {
            CalcFormula = Exist("Bank Account Ledger Entry" WHERE("Document No." = FIELD("Receipt No."),
                                                                   "Posting Date" = FIELD(Date),
                                                                   Reversed = CONST(true)));
            FieldClass = FlowField;
        }
        field(26; "Bank Slip/Cheque No"; Code[50])
        {
        }
        field(27; "Campus Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(28; "Campus Filter"; Code[20])
        {
            CalcFormula = Lookup(Customer."Global Dimension 1 Code" WHERE("No." = FIELD("Student No.")));
            FieldClass = FlowField;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(29; "Date Filter"; Date)
        {
        }
        field(30; "Report Type"; Code[20])
        {
        }
        field(31; "TEST FIELD"; Boolean)
        {
        }
        field(32; Drawer; Text[50])
        {
            CalcFormula = Lookup("Student Payments"."Drawer's Name" WHERE("Student No." = FIELD("Student No."),
                                                                           "Cheque No" = FIELD("Bank Slip/Cheque No")));
            FieldClass = FlowField;
        }
        field(50000; "Bank Reversed"; Boolean)
        {
            CalcFormula = Lookup("Bank Account Ledger Entry".Reversed WHERE("Document No." = FIELD("Receipt No.")));
            FieldClass = FlowField;
        }
        field(50001; Remarks; Text[100])
        {
        }
        field(50002; "Drawers Name"; Text[100])
        {
            CalcFormula = Lookup("Student Payments"."Drawer's Name" WHERE("Student No." = FIELD("Student No."),
                                                                           "Amount to pay" = FIELD(Amount),
                                                                           "Bank No." = FIELD("Bank Code"),
                                                                           "Bank Slip Date" = FIELD("Bank Slip Date")));
            FieldClass = FlowField;
        }
        field(50003; "Doc Exits in GL"; Integer)
        {
            CalcFormula = Count("G/L Entry" WHERE("Document No." = FIELD("Receipt No.")));
            FieldClass = FlowField;
        }
        field(50004; "Stud No. Exist in GL"; Integer)
        {
            CalcFormula = Count("G/L Entry" WHERE("Document No." = FIELD("Student No."),
                                                   Amount = FIELD(Amount)));
            FieldClass = FlowField;
        }
        field(50005; "Bank Reversed-Stud"; Integer)
        {
            CalcFormula = Count(Receipt WHERE("Student No." = FIELD("Student No."),
                                               Amount = FIELD(Amount),
                                               Date = FIELD(Date)));
            FieldClass = FlowField;
        }
        field(50006; Programme; Code[20])
        {
            CalcFormula = Lookup("Course Registration".Programme WHERE("Student No." = FIELD("Student No."),
                                                                        Posted = FILTER(true)));
            FieldClass = FlowField;
            TableRelation = Programme.Code;
        }
        field(50007; "Reg ID"; Code[20])
        {
        }
        field(50008; "Posted Doc No"; Code[20])
        {
            CalcFormula = Lookup("Bank Account Ledger Entry"."Document No." WHERE(Amount = FIELD(Amount),
                                                                                   Description = FIELD("Student Name"),
                                                                                   "Posting Date" = FIELD("Transaction Date")));
            FieldClass = FlowField;
        }
        field(50009; Semester; Code[20])
        {
        }
        field(50010; "Payment Sem"; Code[20])
        {
            CalcFormula = Lookup("Student Payments".Semester WHERE("Student No." = FIELD("Student No."),
                                                                    "Transaction Date" = FIELD("Transaction Date")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Receipt No.")
        {
        }
        key(Key2; "User ID")
        {
        }
        key(Key3; "Student Name")
        {
        }
        key(Key4; "Student No.", Semester)
        {
            SumIndexFields = Amount;
        }
        key(Key5; "Payment Mode")
        {
        }
        key(Key6; "Student No.", Date)
        {
            SumIndexFields = Amount;
        }
        key(Key7; Date)
        {
        }
        key(Key8; "Bank Code", "Payment Mode", Date)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        IF Posted = TRUE THEN BEGIN
            GenSetup.GET;
            IF (Date > GenSetup."Allow Posting To") OR (Date < GenSetup."Allow Posting From") THEN
                ERROR('Modification or deletion out of the allowed range not allowed.');


            ERROR('Deletion is NOT allowed for the receipts');
        END;
        ERROR('Deletion is NOT allowed for the receipts');
    end;

    trigger OnModify()
    begin

        GenSetup.GET;
        //IF (Date > GenSetup."Allow Posting To") OR (Date < GenSetup."Allow Posting From") THEN
        //ERROR('Modification or deletion out of the allowed range not allowed.')
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GenSetup: Record "General Set-Up";
        Rcpt: Record Receipt;
}

