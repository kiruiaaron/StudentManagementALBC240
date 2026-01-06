
page 51523047 "Clearance List"
{
    CardPageID = Clearance;
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Clearance Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Date Completed"; Rec."Date Completed")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Student Signature"; Rec."Student Signature")
                {
                }
                field("Deans Cleared"; Rec."Deans Cleared")
                {
                }
                field("Faculty Cleared"; Rec."Faculty Cleared")
                {
                }
                field("Sports Cleared"; Rec."Sports Cleared")
                {
                }
                field("Finance Cleared"; Rec."Finance Cleared")
                {
                }
                field("Library Cleared"; Rec."Library Cleared")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

