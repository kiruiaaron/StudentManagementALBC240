page 51523778 "Staff Clearance List-Pend-All"
{
    CardPageID = "Staff Clearance";
    Editable = false;
    PageType = List;
    SourceTable = 51523436;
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
            }
        }
    }

    actions
    {
    }
}

