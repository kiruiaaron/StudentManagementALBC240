page 51523419 "ACA-Clearance Std Approvers"
{
    Caption = 'Clearance Std Approvers';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance Std Approvers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance Level Code";Rec."Clearance Level Code")
                {
                }
                field("Clear By Id";Rec."Clear By Id")
                {
                }
                field(Active; Rec.Active)
                {
                }
            }
        }
    }

    actions
    {
    }
}

