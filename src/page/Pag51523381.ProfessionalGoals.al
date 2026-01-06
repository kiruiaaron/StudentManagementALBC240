page 51523381 "Professional Goals"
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
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Agreed Performance Targets";Rec."Agreed Performance Targets")
                {
                }
                field("Resources Required";Rec."Resources Required")
                {
                }
                field("Weighting(%)";Rec."Weighting(%)")
                {
                }
                field("Self Rating(%)";Rec."Self Rating(%)")
                {
                }
                field("Actual Performance";Rec."Actual Performance")
                {
                }
                field("Average Rating(%)";Rec."Average Rating(%)")
                {
                }
                field("Appraisal No";Rec."Appraisal No")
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

