

table 51523351 "Payroll Line"
{
    DrillDownPageID = 51523657;
    LookupPageID = 51523657;

    fields
    {
        field(1; "Payroll Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Payroll Period"; Date)
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payroll Header";
        }
        field(20; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(30; "Employee No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF HREmployeeRec.GET("Employee No.") THEN BEGIN
                    "Employee Name" := HREmployeeRec.FullName;
                    "Employee Department" := HREmployeeRec."Department Code";
                END ELSE BEGIN
                    "Employee Name" := '';
                    "Employee Department" := '';
                END;
            end;
        }
        field(40; "Employee Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50; "Gross Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Variance := ABS("Gross Amount") - ABS("Previous Gross Amount");
                IF Variance < 0 THEN
                    Variance := Variance * -1;
            end;
        }
        field(60; "Previous Payroll Period"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70; "Previous Gross Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Variance := ABS("Gross Amount") - ABS("Previous Gross Amount");
                IF Variance < 0 THEN
                    Variance := Variance * -1;
            end;
        }
        field(80; Variance; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(90; Remarks; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(100; "Employee Department"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Payroll Code", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        PayrollHead.RESET;
        PayrollHead.SETRANGE("No.", "Payroll Code");
        PayrollHead.SETRANGE(Status, PayrollHead.Status::"Pending Approval", PayrollHead.Status::Approved);
        IF PayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to delete ' + FORMAT(PayrollHead.Status) + 'records');
        END;
    end;

    trigger OnModify()
    begin
        PayrollHead.RESET;
        PayrollHead.SETRANGE("No.", "Payroll Code");
        PayrollHead.SETRANGE(Status, PayrollHead.Status::"Pending Approval", PayrollHead.Status::Approved);
        IF PayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to modify ' + FORMAT(PayrollHead.Status) + 'records');
        END;
    end;

    trigger OnRename()
    begin
        PayrollHead.RESET;
        PayrollHead.SETRANGE("No.", "Payroll Code");
        PayrollHead.SETRANGE(Status, PayrollHead.Status::"Pending Approval", PayrollHead.Status::Approved);
        IF PayrollHead.FIND('-') THEN BEGIN
            ERROR('You are not allowed to rename ' + FORMAT(PayrollHead.Status) + 'records');
        END;
    end;

    var
        HREmployeeRec: Record "HR Employee";
        UnitRec: Record 51523209;
        PayrollHead: Record "Payroll Header";
}

