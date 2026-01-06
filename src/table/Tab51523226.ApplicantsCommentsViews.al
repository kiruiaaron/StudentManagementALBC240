

table 51523226 "Applicants Comments/Views"
{

    fields
    {
        field(1;"Applicant No";Code[20])
        {
        }
        field(2;Date;Date)
        {
        }
        field(3;"Views/Comments";Text[150])
        {
        }
        field(4;LineNo;Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1;"Applicant No",LineNo)
        {
        }
    }

    fieldgroups
    {
    }
}

