

table 51523291 "Approval Setup Matrix"
{
    DrillDownPageID = 51523399;
    LookupPageID = 51523399;

    fields
    {
        field(1; "Department Code"; Code[50])
        {
            CaptionClass = '1,2,3';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(2; "User ID"; Code[50])
        {
            TableRelation = "User Setup";

            trigger OnValidate()
            begin
                UserSetup.GET("User ID");
                Email := UserSetup."E-Mail";
            end;
        }
        field(3; Email; Text[30])
        {
            Editable = false;
        }
        field(4; "HOD Approver"; Boolean)
        {
        }
        field(5; HOD; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Department Code", "User ID")
        {
        }
    }

    fieldgroups
    {
    }

    var
        UserSetup: Record "User Setup";
}

