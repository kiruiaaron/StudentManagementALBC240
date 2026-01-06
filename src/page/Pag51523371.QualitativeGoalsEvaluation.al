
page 51523371 "Qualitative Goals-Evaluation"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Appraisal Qualitative Lines";
    SourceTableView = WHERE("Appraisal Heading Type"=FILTER("Qualitative Goals"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Qualitative Goal";Rec."Qualitative Goal")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Appraisee's comments";Rec."Appraisee's comments")
                {
                }
                field("Appraiser's Comments";Rec."Appraiser's Comments")
                {
                }
                field("Supervisor Rating(%)";Rec."Supervisor Rating(%)")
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
        Rec."Appraisal Heading Type":=Rec."Appraisal Heading Type"::"Qualitative Goals";
    end;
}

