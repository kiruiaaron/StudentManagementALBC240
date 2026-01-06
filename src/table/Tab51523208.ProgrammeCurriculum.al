

table 51523208 "Programme Curriculum"
{
    DrillDownPageID = 51523331;
    LookupPageID = 51523331;

    fields
    {
        field(1;"Programme Code";Code[20])
        {
            TableRelation = Programme.Code;
        }
        field(2;"Year Option";Option)
        {
            OptionCaption = 'Year 1,Year 2,Year 3,Year 4';
            OptionMembers = "Year 1","Year 2","Year 3","Year 4";
        }
        field(3;Unit;Code[20])
        {
            TableRelation = "Units/Subjects.".Code;
        }
        field(4;"GSS Curriculum";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;Unit,"Programme Code","GSS Curriculum")
        {
        }
        key(Key2;"Programme Code","Year Option",Unit)
        {
        }
    }

    fieldgroups
    {
    }
}

