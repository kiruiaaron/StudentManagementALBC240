page 51523704 "Space Booking List-Rejected"
{
    CardPageID = "Space Booking";
    Editable = false;
    PageType = List;
    SourceTable = "Space Booking";
    SourceTableView = WHERE(Status=FILTER(Rejected));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No.";Rec."No.")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Space Code";Rec."Space Code")
                {
                }
                field("Space Name";Rec."Space Name")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Booking Start Date";Rec."Booking Start Date")
                {
                }
                field("Booking End Date";Rec."Booking End Date")
                {
                }
                field("No of Days Booked";Rec."No of Days Booked")
                {
                }
                field("Booking Start Time";Rec."Booking Start Time")
                {
                }
                field("Booking End Time";Rec."Booking End Time")
                {
                }
                field("No. of Hours";Rec."No. of Hours")
                {
                }
                field("No. of Attendees";Rec."No. of Attendees")
                {
                }
                field("Prefereed Layout";Rec."Prefereed Layout")
                {
                }
                field("Requested By";Rec."Requested By")
                {
                }
                field("Requested Date";Rec."Requested Date")
                {
                }
                field("Requested Time";Rec."Requested Time")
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
        Rec.SETRANGE("Requested By",USERID);
        Rec.FILTERGROUP(0);
    end;
}

