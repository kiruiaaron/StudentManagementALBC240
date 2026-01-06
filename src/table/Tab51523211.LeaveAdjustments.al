
table 51523211 "Leave Adjustments"
{
    DrillDownPageID = 51523239;
    LookupPageID = 51523239;

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                    HumanResSetup.GET;
                    //TODONoSeriesMgt.TestManual(HumanResSetup."Leave Adjustment Nos");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; "Employee No."; Code[20])
        {
            TableRelation = "HR Employee";

            trigger OnValidate()
            begin
                Employee.GET("Employee No.");
                "Employee Name" := Employee.FullName;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
        }
        field(4; "Transaction Type"; Option)
        {
            OptionMembers = " ",PositiveAdjustment,NegativeAdjustment;
        }
        field(5; "Leave Type"; Code[10])
        {
            TableRelation = "Leave Types";

            trigger OnValidate()
            begin
                IF (("Leave Type" = 'ANNUAL') OR ("Leave Type" = 'ANNUALCON') OR ("Leave Type" = 'ANNUALDVC') OR ("Leave Type" = 'ANNUALVC')) THEN BEGIN
                    Employee.GET("Employee No.");
                    Employee.TESTFIELD(Status, Employee.Status::Normal);
                    "Leave Balance" := Employee."Leave Balance";
                END ELSE
                    IF "Leave Type" = 'PATERNITY' THEN BEGIN
                        Employee.GET("Employee No.");
                        Employee.TESTFIELD(Status, Employee.Status::Normal);
                        IF Employee.Gender <> Employee.Gender::Male THEN
                            ERROR('Only male employees are allowed to apply for this leave');
                    END ELSE
                        IF "Leave Type" = 'MATERNITY' THEN BEGIN
                            Employee.GET("Employee No.");
                            Employee.TESTFIELD(Status, Employee.Status::Normal);
                            IF Employee.Gender <> Employee.Gender::Female THEN
                                ERROR('Only female employees are allowed to apply for this leave');
                        END ELSE
                            IF "Leave Type" = 'SICK' THEN BEGIN
                                Employee.GET("Employee No.");
                                Employee.TESTFIELD(Status, Employee.Status::Normal);
                            END;
            end;
        }
        field(6; Description; Text[100])
        {
        }
        field(7; "No. of Days"; Decimal)
        {
        }
        field(8; "Adjustment Date"; Date)
        {
        }
        field(9; "Last Modified By"; Code[20])
        {
        }
        field(10; "Last Modified Date"; Date)
        {
        }
        field(11; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(12; "Leave Status"; Option)
        {
            OptionMembers = Open,Adjusted,Earned;
        }
        field(13; "Adjustment Year"; Date)
        {
        }
        field(14; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Leave Balance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "Leave Type", "Employee No.", "Transaction Type", "Adjustment Date")
        {
            SumIndexFields = "No. of Days";
        }
        key(Key3; "Adjustment Date")
        {
        }
        key(Key4; "Leave Type", "Employee No.", "Transaction Type", "Leave Status", "Adjustment Date", "Adjustment Year")
        {
            SumIndexFields = "No. of Days";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
            HumanResSetup.GET;
            //TODOHumanResSetup.TESTFIELD("Leave Adjustment Nos");
            //NoSeriesMgt.InitSeries(HumanResSetup."Leave Adjustment Nos", xRec."No. Series", 0D, "No.", "No. Series");
        END;

        "Adjustment Date" := TODAY;
    end;

    trigger OnModify()
    begin
        "Last Modified By" := USERID;
        "Last Modified Date" := TODAY;
    end;

    trigger OnRename()
    begin
        "Last Modified By" := USERID;
        "Last Modified Date" := TODAY;
    end;

    var
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LeaveAdjRec: Record "Leave Adjustments";
        Employee: Record "HR Employee";

    procedure AssistEdit(OldLeaveAdjRec: Record "Leave Adjustments"): Boolean
    begin
        WITH LeaveAdjRec DO BEGIN
            LeaveAdjRec := Rec;
            HumanResSetup.GET;
            //HumanResSetup.TESTFIELD("Leave Adjustment Nos");
            //TODO IF NoSeriesMgt.SelectSeries(HumanResSetup."Leave Adjustment Nos", OldLeaveAdjRec."No. Series", "No. Series") THEN BEGIN
            //     HumanResSetup.GET;
            //     HumanResSetup.TESTFIELD("Leave Adjustment Nos");
            //     NoSeriesMgt.SetSeries("No.");
            //     Rec := LeaveAdjRec;
            //     EXIT(TRUE);
            // END;
        END;
    end;
}

