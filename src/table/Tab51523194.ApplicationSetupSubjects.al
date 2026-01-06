

table 51523194 "Application Setup Subjects"
{

    fields
    {
        field(1;"Code";Code[20])
        {
            Description = 'Stores the code of the subject in the database';
        }
        field(2;Description;Text[50])
        {
            Description = 'Stores the name of the subject';
        }
        field(3;"Examination Body";Option)
        {
            OptionCaption = ' ,KCSE,KCE,EACE,KACE,EAAC,UCSE,UACE,TCE,TACE,SCSE,GCE,IGCSE';
            OptionMembers = " ",KCSE,KCE,EACE,KACE,EAAC,UCSE,UACE,TCE,TACE,SCSE,GCE,IGCSE;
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

