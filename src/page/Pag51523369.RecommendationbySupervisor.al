page 51523369 "Recommendation by Supervisor"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Perf and Prof Lines";
    SourceTableView = WHERE("Appraisal Heading Type"=CONST("Professional Goals"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                }
                field("Appraiser's Comments";Rec."Appraiser's Comments")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Appraisal Heading Type" := Rec."Appraisal Heading Type"::"Professional Goals";
    end;
}

