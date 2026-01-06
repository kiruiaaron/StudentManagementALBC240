
page 51523314 "Succesion Planning"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = true;
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("First Name"; Rec."First Name")
                {
                    Editable = false;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Editable = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Editable = false;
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
                field("Position To Succeed"; Rec."Position To Succeed")
                {
                }
                field("Succesion Date"; Rec."Succesion Date")
                {
                }
            }
            part(KPA_; SuccessionGaps)
            {
                SubPageLink = "Employee No" = FIELD("No."),
                              "Job Id" = FIELD("Position To Succeed");
            }
            part(KPA; "Succession Requirements")
            {
                SubPageLink = "Employee No." = FIELD("No."),
                              "Need Source" = CONST(Succesion);
            }
            // field(;'')
            // {
            //     CaptionClass = Text19065507;
            //     Style = Strong;
            //     StyleExpr = TRUE;
            // }//todo
            // field(;'')
            // {
            //     CaptionClass = Text19062331;
            //     Style = Strong;
            //     StyleExpr = TRUE;
            // }//todo
        }
    }

    actions
    {
    }

    var
        JobReq: Record "Student Charges";
        Text19062331: Label 'Requirements Gaps';
        Text19065507: Label 'Succesion Training and Development Requirements';
}

