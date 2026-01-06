page 51523418 "ACA-Clearance Dept. Approvers"
{
    Caption = 'Clearance Dept. Approvers';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance Dept. Approvers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance Level Code";Rec."Clearance Level Code")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Clear By Id";Rec."Clear By Id")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Priority Level";Rec."Priority Level")
                {
                }
            }
        }
    }

    actions
    {
    }
}

