

table 51523225 "Applicants Document Link"
{

    fields
    {
        field(1;"Applicant No";Code[20])
        {
            NotBlank = true;
            TableRelation = Applicants."No.";
        }
        field(2;"Document Description";Text[100])
        {
            NotBlank = true;
        }
        field(3;"Document Link";Text[200])
        {
        }
        field(4;"Line No.";Integer)
        {
        }
    }

    keys
    {
        key(Key1;"Applicant No","Document Description")
        {
        }
    }

    fieldgroups
    {
    }
}

