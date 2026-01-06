
page 51523020 "Application Registrar Approval"
{
    CardPageID = "Application Form Header";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "Application Form Header";
    SourceTableView = WHERE(Status = CONST(Department),
                            "Receipt Slip No." = FILTER(<> ''));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No."; Rec."Application No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                action("Academic Background Subjects")
                {
                    Caption = 'Academic Background Subjects';
                    Image = History;
                    Promoted = true;
                    RunObject = Page "Application Form Academic";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Professional Qualifications")
                {
                    Caption = 'Professional Qualifications';
                    Image = ProfileCalender;
                    Promoted = true;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Employment History")
                {
                    Caption = 'Employment History';
                    Image = Employee;
                    Promoted = true;
                    RunObject = Page "Application Form Employment";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Academic Referees")
                {
                    Caption = 'Academic Referees';
                    Image = CustomerContact;
                    Promoted = true;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
            }
        }
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Mark as Documents Verified")
                {
                    Caption = 'Mark as Documents Verified';
                    Image = PostApplication;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        /*Send the current record to the department approval stage*/
                        IF CONFIRM('Mark as Documents Verified?', TRUE) = FALSE THEN BEGIN EXIT END;
                        /*
                        {Check if the receipt slip no is entered}
                        IF "Receipt Slip No."='' THEN
                          BEGIN
                            ERROR('Please ensure that the Bank Deposit slip number is inserted');
                          END;
                        {Check if the slip date is inserted}
                        IF "Date Of Receipt Slip"=0D THEN
                          BEGIN
                            ERROR('Please ensure that the Bank Deposit Slip Date is inserted');
                          END;
                        
                        {This function transfers the details of the applicant to the admissions database table}
                        */
                        //PrintAdmission:=FALSE;
                        //TransferToAdmission(PrintAdmission);
                        //Rec.Status:=Rec.Status::"Admission Letter";
                        //TESTFIELD("Documents Verification Remarks");
                        //"Documents Verified":=TRUE;
                        Rec.MODIFY;
                        MESSAGE('The Application has been sent to ''Pending Admission Confirmation''');

                    end;
                }
            }
        }
    }
}

