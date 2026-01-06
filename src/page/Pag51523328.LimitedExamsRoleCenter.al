page 51523328 "Limited Exams Role Center"
{
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
            }
        }
    }

    actions
    {
        area(sections)
        {
            group("Self Service")
            {
                Caption = 'Self Service';
                Image = SNInfo;
                action("Stores Requisitions")
                {
                    Caption = 'Stores Requisitions';
                    RunObject = Page "Store Requistion List";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase Requisition";
                    Visible = false;
                }
                action("Imprest Requisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprest List UP";
                }
                action("Imprest Surrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "HR Leave Requisition List";
                }
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation Pending Approval")
                {
                    RunObject = Page "Petty Cash-Pending";
                }
                action("Facilitation Approved")
                {
                    RunObject = Page "Petty Cash-Approved";
                }
                action("Facilitation New")
                {
                    RunObject = Page "Petty Cash-Open";
                }
            }
        }
        area(reporting)
        {
            group("Examinations Reports")
            {
                group(AfterExam)
                {
                    Caption = 'After Exams';
                    Image = "Report";
                    action("Examination Clearance")
                    {
                        Caption = 'Examination Clearance';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Examination Audit";
                    }
                }
            }
            group(Periodic)
            {
                Caption = 'Periodic Reports';
            }
        }
        area(embedding)
        {
            action("Student Card")
            {
                Enabled = false;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                //The property 'PromotedOnly' can only be set if the property 'Promoted' is set to 'true'
                //PromotedOnly = true;
                RunObject = Page "Student Exam List";
                Visible = false;
            }
        }
    }
}

