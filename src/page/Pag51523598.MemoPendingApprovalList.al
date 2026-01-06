

page 51523598 "Memo Pending Approval List"
{
    CardPageID = "Memo Card- Pending Approval";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Memo Header";
    SourceTableView = WHERE("Approval Status" = FILTER("Pending Approval"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Approval Status"; Rec."Approval Status")
                {
                }
                field(Subject; Rec.Subject)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETRANGE("User ID", USERID);
        Rec.FILTERGROUP(7);
    end;
}

