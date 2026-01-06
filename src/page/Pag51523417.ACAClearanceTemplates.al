page 51523417 "ACA-Clearance Templates"
{
    Caption = 'Clearance Templates';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ACA-Clearance templates";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Clearance Level Code"; Rec."Clearance Level Code")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Approvers Exists"; Rec."Approvers Exists")
                {
                }
                field("Priority Level"; Rec."Priority Level")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Departmental Clearance Users")
            {
                Caption = 'Departmental Clearance Users';
                Image = ApprovalSetup;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "ACA-Clearance Dept. Approvers";
            }
        }
    }
}

