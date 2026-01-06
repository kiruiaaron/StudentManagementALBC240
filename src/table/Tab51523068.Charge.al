

table 51523068 Charge
{
    DrillDownPageID = 51523091;
    LookupPageID = 51523091;

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
        }
        field(3; Amount; Decimal)
        {
        }
        field(4; "Fixed Amount"; Boolean)
        {
        }
        field(5; "G/L Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(6; Remarks; Text[150])
        {
        }
        field(7; "Total Income"; Decimal)
        {
            Editable = false;
        }
        field(8; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(9; "Recover First"; Boolean)
        {
        }
        field(10; "Total Billing"; Decimal)
        {
            Editable = false;
        }
        field(11; "No Billing"; Boolean)
        {
        }
        field(12; Penalty; Boolean)
        {
        }
        field(13; Campus; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(14; "Distribution %"; Decimal)
        {
        }
        field(15; "Distribution Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(16; Programme; Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(17; "Exemption Charge"; Boolean)
        {
        }
        field(50000; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));
        }
        field(50001; Supplemetary; Boolean)
        {
        }
        field(50002; "Programme Category"; Code[20])
        {
            TableRelation = "Exam Category".Code;
        }
        field(50003; "Programme Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Certificate,Diploma,Advance Diploma,Degree,Masters,PHD';
            OptionMembers = " ",Certificate,Diploma,"Advance Diploma",Degree,Masters,PHD;
        }
        field(50004; "Charge Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Application Fee,Exam Fee';
            OptionMembers = " ","Application Fee","Exam Fee";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

