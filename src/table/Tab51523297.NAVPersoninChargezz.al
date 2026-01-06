

table 51523297 "NAV-PersoninChargezz"
{

    fields
    {
        field(1;"NO.";Code[10])
        {
        }
        field(2;"Person in charge";Option)
        {
            OptionMembers = VC,DVCAC,DVCFIN;
        }
    }

    keys
    {
        key(Key1;"NO.")
        {
        }
    }

    fieldgroups
    {
    }
}

