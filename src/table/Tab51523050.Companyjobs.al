
table 51523050 "Company jobs"
{

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            NotBlank = false;
        }
        field(2; "Job Description"; Text[250])
        {
        }
        field(3; "No of Posts"; Integer)
        {
        }
        field(4; "Position Reporting to"; Code[20])
        {
            TableRelation = "Company jobs"."Job ID";
        }
        field(5; "Occupied Position"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE(Position = FIELD("Job ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Vacant Posistions"; Integer)
        {
        }
        field(7; "Score code"; Code[20])
        {
        }
        field(8; "Dimension 1"; Code[20])
        {
            CaptionClass = '1,1,1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(9; "Dimension 2"; Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(10; "Dimension 3"; Code[20])
        {
            CaptionClass = '1,2,3';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(11; "Dimension 4"; Code[20])
        {
            CaptionClass = '1,2,4';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));
        }
        field(12; "Dimension 5"; Code[20])
        {
            CaptionClass = '1,2,5';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5));
        }
        field(13; "Dimension 6"; Code[20])
        {
            CaptionClass = '1,2,6';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6));
        }
        field(14; "Dimension 7"; Code[20])
        {
            CaptionClass = '1,2,7';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(7));
        }
        field(15; "Dimension 8"; Code[20])
        {
            CaptionClass = '1,2,8';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(8));
        }
        field(16; "No of Position"; Integer)
        {
        }
        field(17; "Total Score"; Decimal)
        {
            CalcFormula = Sum("Job Requirement"."Score ID" WHERE("Job Id" = FIELD("Job ID")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Stage filter"; Integer)
        {
        }
        field(19; Objective; Text[250])
        {
        }
        field(21; "Key Position"; Boolean)
        {
        }
        field(22; Category; Code[20])
        {
            TableRelation = Category.Code;
        }
        field(23; Grade; Code[20])
        {
            TableRelation = "Salary Steps"."Step Code" WHERE("Category code" = FIELD(Category));
        }
        field(24; "Primary Skills Category"; Option)
        {
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(25; "2nd Skills Category"; Option)
        {
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(26; "3nd Skills Category"; Option)
        {
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(27; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));
        }
        field(28; "Notice Period"; DateFormula)
        {
        }
        field(29; "Probation Period"; DateFormula)
        {
        }
        field(30; "No. series"; Code[20])
        {
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "Job ID")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Job ID", "Job Description")
        {
        }
    }

    trigger OnInsert()
    begin
        HumanResourcesSetup.GET;
        IF "Job ID" = '' THEN BEGIN
            //TODOHumanResourcesSetup.TESTFIELD("Job Nos");
            //NoSeriesManagement.InitSeries(HumanResourcesSetup."Job Nos", xRec."No. series", 0D, "Job ID", "No. series");

        END;
    end;

    var
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
}

