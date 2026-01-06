
page 51523260 "Enquiry Form"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Enquiry Header";
    SourceTableView = WHERE(Status = FILTER(New));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Enquiry No."; Rec."Enquiry No.")
                {
                }
                field("Enquiry Date"; Rec."Enquiry Date")
                {
                }
                field("Enquiry Type"; Rec."Enquiry Type")
                {
                }
                field(Surname; Rec.Surname)
                {
                    Caption = '*Surname';
                }
                field("Other Names"; Rec."Other Names")
                {
                    Caption = '*Other Names';
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Gender; Rec.Gender)
                {
                    Caption = '*Gender';
                }
                field("Passport/National ID Number"; Rec."Passport/National ID Number")
                {
                }
                field("Permanent Home Address"; Rec."Permanent Home Address")
                {
                }
                field("Correspondence Address"; Rec."Correspondence Address")
                {
                }
                field("Mobile Number"; Rec."Mobile Number")
                {
                    Caption = '*Mobile Number';
                }
                field("Home Telephone No."; Rec."Home Telephone No.")
                {
                    Caption = '*Alternate Phone No';
                }
                field("Office Telephone No."; Rec."Office Telephone No.")
                {
                }
                field("Fax Number"; Rec."Fax Number")
                {
                }
                field("Email Address"; Rec."Email Address")
                {
                }
                field(Programme; Rec.Programme)
                {
                    Caption = '*Programme';
                }
                field("Programme Stage"; Rec."Programme Stage")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Intake; Rec.Intake)
                {
                    Caption = '*Intake';
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                field("How You knew about us"; Rec."How You knew about us")
                {
                }
                field("Introduced By"; Rec."Introduced By")
                {
                }
                field("Introduction No"; Rec."Introduction No")
                {
                }
                field("Form Serial No"; Rec."Form Serial No")
                {
                }
                field(Query; Rec.Query)
                {
                }
                field(Closed; Rec.Closed)
                {
                    Editable = false;
                }
            }
            /* group(Response)
            {
                Caption = 'Response';
                field(Response; Rec.Response)
                {
                }
            } *///TODO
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
        area(creation)
        {
            action(Submitt)
            {
                Image = Card;

                trigger OnAction()
                begin
                    Rec.TESTFIELD("Name(Surname First)");
                    // TESTFIELD("Date of Birth");
                    Rec.TESTFIELD(Gender);
                    //  TESTFIELD("Passport/National ID Number");
                    Rec.TESTFIELD(Programme);
                    Rec.Status := Rec.Status::Pending;
                    REC.MODIFY;
                    MESSAGE('Submitted successfully');
                end;
            }
        }
    }

    var
        EnableDisable: Boolean;
       // SMTPMail: Codeunit "400";
        mContent: Text[200];
        mSubject: Text;
        mEmails: Text;
        UserS: Record "User Setup";
        SenderMail: Text;
      //TODO  SMTPMailSetup: Record 409;
        CompanyInformation: Record 79;
        ConfirmReply: Label 'Are you sure you want to Respond to the client?';
}

