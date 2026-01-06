
page 51523424 "ACA-Student Aluminae List"
{
    Caption = 'Student Aluminae List';
    CardPageID = "Student Aluminae";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;
    //todo SourceTableView = WHERE("Customer Type" = CONST(Student),Status = FILTER(Alluminae));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                // field("ID No"; Rec."ID No")
                // {
                // }//todo
                field("Date Registered"; Rec."Date Registered")
                {
                }
                field("Payments By"; Rec."Payments By")
                {
                }
                field("Membership No"; Rec."Membership No")
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//todo
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Religion; Rec.Religion)
                {
                    Caption = 'Religion';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    Caption = 'Posting Group';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                }
                field(Blocked; Rec.Blocked)
                {
                }
                // field(Status; Rec.Status)
                // {
                //     Editable = false;
                // }//todo
                // field(Picture; Rec.Picture)
                // {
                // }//todo
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                field("Telex No."; Rec."Telex No.")
                {
                }
                field("Fax No."; Rec."Fax No.")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action("Registration Details")
                {
                    Caption = 'Registration Details';
                    Image = DepositSlip;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("Re-Activate Record")
                {
                    Caption = 'Re-Activate Record';
                    Image = AddAction;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to re-activate student?', TRUE) = TRUE THEN BEGIN
                            //todo Rec.Status:=Rec.Status::Current;
                            Rec.MODIFY;
                        END;
                    end;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Customer Type" := Rec."Customer Type"::Student;
    end;

    var
        PictureExists: Boolean;
}

