page 51523321 "Lecturers Password"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Employee";
    SourceTableView = WHERE(Lecturer = CONST(true));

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
            field("Lecturer Password"; Rec."Lecturer Password")
            {
                ExtendedDatatype = Masked;
            }
            field("Portal Password"; Rec."Portal Password")
            {
            }
            field("Changed Password"; Rec."Changed Password")
            {
            }
        }
    }

    actions
    {
    }

    var
        KPACode: Code[20];
}

