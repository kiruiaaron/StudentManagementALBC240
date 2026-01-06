
page 51523379 "Performance Goals"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Perf and Prof Lines";
    SourceTableView = WHERE("Appraisal Heading Type" = FILTER("Performance Goals"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Agreed Performance Targets"; Rec."Agreed Performance Targets")
                {
                }
                field("Resources Required"; Rec."Resources Required")
                {
                }
                field("Weighting(%)"; Rec."Weighting(%)")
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
        Rec."Appraisal Heading Type" := Rec."Appraisal Heading Type"::"Performance Goals";
    end;
}

