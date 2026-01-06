
page 51523216 "Leave Application Processed"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Leave Application";
    SourceTableView = WHERE("Leave Status" = FILTER(Approved | Rejected));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application Code"; Rec."Application Code")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Leave Code"; Rec."Leave Code")
                {
                }
                field("Days Applied"; Rec."Days Applied")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Return Date"; Rec."Return Date")
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Leave Status"; Rec."Leave Status")
                {
                }
                field("Leave Approval By"; Rec."Leave Approval By")
                {
                }
                field("Leave Approval Date"; Rec."Leave Approval Date")
                {
                }
                field(Comments; Rec.Comments)
                {
                }
                field(Taken; Rec.Taken)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        LUserSetupRec: Record "User Setup";
    begin
    end;
}

