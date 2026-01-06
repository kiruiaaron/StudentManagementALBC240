page 51523193 "Emp Qualification"
{
    AutoSplitKey = true;
    MultipleNewLines = true;
    PageType = Document;
    SaveValues = true;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("First Name"; Rec."First Name")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Editable = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Editable = false;
                    Enabled = true;
                }
                field(Initials; Rec.Initials)
                {
                    Editable = false;
                }
                field("ID Number"; Rec."ID Number")
                {
                    Editable = false;
                }
                field(Gender; Rec.Gender)
                {
                    Editable = false;
                }
                field("Department Code"; Rec."Department Code")
                {
                    Editable = false;
                }
                field(Position; Rec.Position)
                {
                    Editable = false;
                }
                field("Contract Type"; Rec."Contract Type")
                {
                    Editable = false;
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                    Editable = false;
                }
            }
            part(Qualifications; "Employee Qualification")
            {
                SubPageLink = "Employee No."=FIELD("No.");
            }
        }
    }

    actions
    {
    }

    var
        Text19020326: Label 'Qualification';
}

