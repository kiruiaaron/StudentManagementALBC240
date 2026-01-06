page 51523373 "Professional Goals-Evaluation"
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
                    Editable = false;
                }
                field("Agreed Performance Targets";Rec."Agreed Performance Targets")
                {
                    Editable = false;
                }
                field("Resources Required";Rec."Resources Required")
                {
                    Editable = false;
                }
                field("Weighting(%)";Rec."Weighting(%)")
                {
                    Editable = false;
                }
                field("Actual Performance";Rec."Actual Performance")
                {
                }
                field("Self Rating(%)";Rec."Self Rating(%)")
                {
                }
                field("Supervisor Rating(%)";Rec."Supervisor Rating(%)")
                {
                }
                field("Average Rating(%)";Rec."Average Rating(%)")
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

