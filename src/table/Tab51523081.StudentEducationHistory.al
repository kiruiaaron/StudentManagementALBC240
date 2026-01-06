

table 51523081 "Student Education History"
{

    fields
    {
        field(1; "Student No."; Code[20])
        {
            NotBlank = true;
            TableRelation = Customer."No.";
        }
        field(2; From; Date)
        {
            NotBlank = true;
        }
        field(3; "To"; Date)
        {
            NotBlank = true;
        }
        field(4; Qualifications; Text[150])
        {
            NotBlank = true;
        }
        field(5; Instituition; Text[150])
        {
        }
        field(6; Remarks; Text[200])
        {
            Editable = true;
        }
    }

    keys
    {
        key(Key1; "Student No.")
        {
        }
    }

    fieldgroups
    {
    }
}

