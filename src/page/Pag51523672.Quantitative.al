

page 51523672 Quantitative
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Probation Perf Evaluation";
    SourceTableView = WHERE("Appraisal Heading Type"=FILTER("Performance Goals"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Goals Description"; Rec."Goals Description")
                {
                    Caption = 'Performance Goals';
                    Editable = false;
                }
                field("Agreed Performance Targets"; Rec."Agreed Performance Targets")
                {
                }
                field("Weighting(%)"; Rec."Weighting(%)")
                {
                    Editable = false;
                }
                field("Actual Performance"; Rec."Actual Performance")
                {
                }
                field("Supervisor Rating(%)"; Rec."Supervisor Rating(%)")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Appraisal Heading Type":=Rec."Appraisal Heading Type"::"Performance Goals";
    end;
}

