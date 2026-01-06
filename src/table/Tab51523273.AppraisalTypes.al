

table 51523273 "Appraisal Types"
{
    DrillDownPageID = 51523398;
    LookupPageID = 51523398;

    fields
    {
        field(1;"Code";Code[10])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;"Use Template";Boolean)
        {
        }
        field(4;Remarks;Text[100])
        {
        }
        field(5;"Max. Score";Decimal)
        {
        }
        field(6;From;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"To";Date)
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

