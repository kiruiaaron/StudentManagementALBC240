page 51523370 "Appraisal Furture Plans Lines"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Furture Plans Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Performance Gaps / Strengths";Rec."Performance Gaps / Strengths")
                {
                }
                field("Personal Action Plan";Rec."Personal Action Plan")
                {
                }
                field(Timeline;Rec.Timeline)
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
        //"Appraisal Heading Type":="Appraisal Heading Type"::"Performance Goals";
    end;
}

