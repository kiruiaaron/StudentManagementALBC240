

table 51523314 "Salary Advance Request"
{

    fields
    {
        field(1; "Request No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Request Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Employee No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                HREmployee.GET("Employee No.");
                "Employee Name" := HREmployee.FullName;
            end;
        }
        field(4; "Employee Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Payroll Period"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Principal Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Installments <> 0 THEN
                    "Repayment Amount" := "Principal Amount" / Installments;
            end;
        }
        field(7; Installments; Integer)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ("Principal Amount" <> 0) AND (Installments <> 0) THEN
                    "Repayment Amount" := "Principal Amount" / Installments;
            end;
        }
        field(8; "Repayment Amount"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                IF (Installments = 0) AND ("Principal Amount" = 0) THEN
                    Installments := "Principal Amount" / "Repayment Amount";
            end;
        }
        field(9; Status; Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = Open,"Pending Approval",Approved;
        }
        field(30; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 1);
                DimVal.SETRANGE(DimVal.Code, "Global Dimension 1 Code");
                IF DimVal.FIND('-') THEN;
                //"Function Name":=DimVal.Name;
                // UpdateLines;
            end;
        }
        field(56; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 2 Code");
                IF DimVal.FIND('-') THEN;
                //Budget Center Name":=DimVal.Name ;
                //UpdateLines
            end;
        }
        field(57; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(58; "Purpose of Advance"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Request No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        IF "Request No." = '' THEN BEGIN
            HumanResourcesSetup.GET;
            //TODO  HumanResourcesSetup.TESTFIELD("Pension Relief Amount");
            //NoSeriesManagementCu.InitSeries(HumanResourcesSetup.,xRec."No. Series",TODAY,"Request No.","No. Series");
            "Request Date" := TODAY;
            IF UserSetup.GET(USERID) THEN;
            // IF HREmployee.GET(UserSetup."Employee ID") THEN
            //     VALIDATE("Employee No.");//TODO

        END
    end;

    var
        DimVal: Record "Dimension Value";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagementCu: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        HREmployee: Record "HR Employee";
}

