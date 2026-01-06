
page 51523194 "Employee Responsibilities"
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
            part(KPA; Responsibilities)
            {
                SubPageLink = "Employee No."=FIELD("No.");
            }
            // field(; '')
            // {
            //     CaptionClass = Text19036414;
            //     Style = Standard;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
    }

    var
        Text19036414: Label 'Responsibilities';
}

