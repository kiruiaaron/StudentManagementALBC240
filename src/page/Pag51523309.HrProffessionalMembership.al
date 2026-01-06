
page 51523309 "Hr Proffessional Membership"
{
    CardPageID = "HR Professional Membership";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Professional Membership";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Date Admitted";Rec."Date Admitted")
                {
                }
                field(Organisation; Rec.Organisation)
                {
                }
                field("Membership Type";Rec."Membership Type")
                {
                }
                field(Designation; Rec.Designation)
                {
                }
                field("Annual Fee";Rec."Annual Fee")
                {
                }
                field("Renewal Date";Rec."Renewal Date")
                {
                }
                field("Company Pays Fees";Rec."Company Pays Fees")
                {
                }
                field("Employee First Name";Rec."Employee First Name")
                {
                }
                field("Employee Last Name";Rec."Employee Last Name")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
            }
        }
    }

    actions
    {
    }
}

