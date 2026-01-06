page 51523742 "Timetable List-Pending"
{
    CardPageID = Timetable;
    PageType = List;
    SourceTable = "Timetable Header";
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
                field(Description;Rec.Description)
                {
                }
                field("Semester Code";Rec."Semester Code")
                {
                }
                field("Campus Code";Rec."Campus Code")
                {
                }
                field("Mode of Study";Rec."Mode of Study")
                {
                }
                field("Created By";Rec."Created By")
                {
                }
                field("Created Date";Rec."Created Date")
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
        Rec.SETRANGE("Created By",USERID);
        Rec.FILTERGROUP(0);
    end;
}

