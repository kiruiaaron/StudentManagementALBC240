
table 51523101 "Exam Periods"
{
    DrillDownPageID = 51523106;
    LookupPageID = 51523106;

    fields
    {
        field(1;"Code";Code[50])
        {
        }
        field(2;Description;Text[150])
        {
        }
        field(3;DeadLine;Date)
        {
        }
        field(4;"Current Period";Boolean)
        {
        }
        field(5;"Academic Year";Code[20])
        {
            TableRelation = "Academic Year";
        }
        field(6;"Use New Grading System";Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Code",Description)
        {
        }
    }

    fieldgroups
    {
    }
}

