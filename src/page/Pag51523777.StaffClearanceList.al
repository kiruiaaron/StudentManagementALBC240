page 51523777 "Staff Clearance List"
{
    CardPageID = "Staff Clearance";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Staff Clearance";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field("Staff No.";Rec."Staff No.")
                {
                }
                field("Staff Name";Rec."Staff Name")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Mode of Exit";Rec."Mode of Exit")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field("Last Employment Date";Rec."Last Employment Date")
                {
                }
                field(Confirmed;Rec.Confirmed)
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }
}

