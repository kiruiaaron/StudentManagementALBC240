
    
table 51523259 "ACA-Clearance Dept. Approvers"
{

    fields
    {
        field(1;"Clearance Level Code";Code[50])
        {
            TableRelation = "ACA-Clearance Level Codes"."Clearance Level Code";
        }
        field(2;Department;Code[30])
        {
           //todo TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=FILTER(=DEPARTMENT));
        }
        field(3;"Clear By Id";Code[30])
        {
            TableRelation = "User Setup";
        }
        field(4;Active;Boolean)
        {
        }
        field(5;"Priority Level";Option)
        {
            OptionCaption = 'Normal,1st Level,Final level';
            OptionMembers = Normal,"1st Level","Final level";
        }
        field(6;Campus;Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
    }

    keys
    {
        key(Key1;"Clearance Level Code",Department,"Clear By Id",Campus)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
           Active:=TRUE;
    end;
}

