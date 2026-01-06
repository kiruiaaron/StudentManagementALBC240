page 51523783 "Staff Clearance List-Supervisr"
{
    CardPageID = "Staff Clearance";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Approve,Release,Related,Prepare,Invoice,Request Approval';
    SourceTable = "Staff Clearance";
    SourceTableView = WHERE(Status=FILTER("Pending Approval"));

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

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETRANGE("Immediate Supervisor",USERID);
        rEC.FILTERGROUP(0);
    end;
}

