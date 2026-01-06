
page 51523427 "ACA-Clearance Conditions List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance Conditions list";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance Level Code";Rec."Clearance Level Code")
                {
                }
                field(Sequence;Rec.Sequence)
                {
                }
                field("Condition to Check";Rec."Condition to Check")
                {
                }
            }
        }
    }

    actions
    {
    }
}

