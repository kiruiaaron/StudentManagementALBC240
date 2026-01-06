page 51523469 "Clearance Comment Sheet"
{
    AutoSplitKey = true;
    Caption = 'Comment Sheet';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Clearance Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the date the comment was created.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the comment itself.';
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Student No."; Rec."Student No.")
                {
                    Visible = false;
                }
                field(Programme; Rec.Programme)
                {
                    Visible = false;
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

