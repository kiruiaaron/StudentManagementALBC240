page 51523474 "ExamCard Exemp Comment Sheet"
{
    AutoSplitKey = true;
    Caption = 'Exam Card Comment Sheet';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Exam Exemption Remarks";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the comment itself.';
                }
                field("Exemption Comment"; Rec."Exemption Comment")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Expirty Date"; Rec."Expirty Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the date the comment was created.';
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

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        //IF Semester = '' THEN
        //MESSAGE('Provide the SEMESTER');
    end;
}

