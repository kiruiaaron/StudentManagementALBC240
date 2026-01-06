page 51523334 "Course Reg. Comment Sheet"
{
    AutoSplitKey = true;
    Caption = 'Comment Sheet';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Course Registration Remarks";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reg. Transacton ID"; Rec."Reg. Transacton ID")
                {
                    Editable = false;
                }
                field("Student No."; Rec."Student No.")
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the date the comment was created.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the comment itself.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetUpNewLine;
    end;
}

