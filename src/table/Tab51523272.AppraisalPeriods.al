

table 51523272 "Appraisal Periods"
{
    DataCaptionFields = Period,Comments;
    DrillDownPageID = 51523397;
    LookupPageID = 51523397;

    fields
    {
        field(1;Period;Code[20])
        {
        }
        field(2;Comments;Text[250])
        {
        }
        field(3;Active;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;Period)
        {
        }
    }

    fieldgroups
    {
    }
}

