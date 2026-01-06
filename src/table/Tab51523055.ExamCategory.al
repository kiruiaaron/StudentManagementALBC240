
table 51523055 "Exam Category"
{
    DrillDownPageID = 51523107;
    LookupPageID = 51523107;

    fields
    {
        field(1;"Code";Code[20])
        {
        }
        field(2;Description;Text[150])
        {
        }
        field(50000;"Block Results Entry";Boolean)
        {
        }
        field(50001;"Block Results Viewing";Boolean)
        {
        }
        field(50002;"Programe Duration";DateFormula)
        {
            DataClassification = ToBeClassified;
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

