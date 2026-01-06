

page 51523660 "CBSL Govt-Audit RoleCenter"
{
    PageType = RoleCenter;
    ApplicationArea = all;
    UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                systempart(MyNotes;MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(sections)
        {
            group("Student Finance")
            {
                Caption = 'Student Finance';
                Image = CostAccounting;
                action(Registration)
                {
                    Caption = 'Student Billing';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List-G";
                }
            }
        }
    }
}

profile "Govt-Audit"
{
    Description = 'Govt-Audit Role Center';
    RoleCenter = "CBSL Govt-Audit RoleCenter";
    Caption = 'Govt-Audit Role Center';
}

