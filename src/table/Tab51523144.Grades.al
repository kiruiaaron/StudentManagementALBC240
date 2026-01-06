

table 51523144 Grades
{
    DrillDownPageID = 51523186;
    LookupPageID = 51523186;

    fields
    {
        field(1;Grade;Code[50])
        {
            NotBlank = true;
        }
        field(2;Description;Text[250])
        {
        }
    }

    keys
    {
        key(Key1;Grade)
        {
        }
    }

    fieldgroups
    {
    }
}

