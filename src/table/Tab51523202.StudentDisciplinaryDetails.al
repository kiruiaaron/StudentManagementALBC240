

table 51523202 "Student Disciplinary Details"
{

    fields
    {
        field(1;"Student No.";Code[20])
        {
            NotBlank = true;
            TableRelation = Customer."No.";
        }
        field(2;Date;Date)
        {
            Caption = 'Start Date';
            NotBlank = true;
        }
        field(3;"Disciplinary Case";Text[250])
        {
            NotBlank = true;
        }
        field(4;"Disciplinary Action";Text[100])
        {
        }
        field(5;Remarks;Text[250])
        {
        }
        field(6;"End Date";Date)
        {
        }
        field(7;Status;Option)
        {
            OptionCaption = ',Deans,Approved,Appeal';
            OptionMembers = ,Deans,Approved,Appeal;
        }
    }

    keys
    {
        key(Key1;"Student No.",Date)
        {
        }
    }

    fieldgroups
    {
    }
}

