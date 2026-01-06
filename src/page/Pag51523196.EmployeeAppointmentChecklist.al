page 51523196 "Employee Appointment Checklist"
{
    PageType = Document;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Initials; Rec.Initials)
                {
                }
                field("ID Number"; Rec."ID Number")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Contract Type"; Rec."Contract Type")
                {
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                }
            }
            part(KPA; "Appointment Checklist")
            {
                SubPageLink = "Employee No."=FIELD("No.");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19077253;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
    }

    var
        Text19077253: Label 'Appointment Checklist';
}

