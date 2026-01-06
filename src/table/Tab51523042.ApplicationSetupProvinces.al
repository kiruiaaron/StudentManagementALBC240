

table 51523042 "Application Setup Provinces"
{

    fields
    {
        field(1;"Code";Code[50])
        {
            Description = 'Stores the code of the district in the database';
        }
        field(2;Description;Text[100])
        {
            Description = 'Stores the district''s description in the database';
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

