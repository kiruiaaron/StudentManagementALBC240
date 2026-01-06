page 51523634 "Survey Verification"
{
    PageType = List;
    SourceTable = "Survey Verification";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Survey Code";Rec."Survey Code")
                {
                }
                field("Unique ID";Rec."Unique ID")
                {
                }
                field("Student No.";Rec."Student No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        Rec.FILTERGROUP(2);
        Rec.SETFILTER("Verification DateTime",'<>%1',0DT);
        Rec.FILTERGROUP(0);
    end;
}

