

page 51523012 "Paid Application Card"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Application Form Header";
    SourceTableView = WHERE("Receipt Slip No." = FILTER(<> ''));

    layout
    {
        area(content)
        {
            group("General Details")
            {
                field("Application No."; Rec."Application No.")
                {
                    Editable = false;
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Editable = false;
                }
                field("Application Form Receipt No."; Rec."Application Form Receipt No.")
                {
                    Caption = 'Receipt No.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        //Check if the receipt number is valid or not
                        EXIT;
                        CustEntry.RESET;
                        //CustEntry.SETRANGE(CustEntry."Source Code",'CASHRECJNL');
                        CustEntry.SETRANGE(CustEntry."Document No.", Rec."Application Form Receipt No.");
                        IF CustEntry.FIND('-') THEN //record has been located in the database
                          BEGIN
                            /*Check if the receipt number has been used by another student*/
                            Apps.RESET;
                            Apps.SETRANGE(Apps."Application Form Receipt No.", Rec."Application Form Receipt No.");
                            IF Apps.FIND('-') THEN BEGIN
                                REPEAT
                                    IF Apps."Application No." <> Rec."Application No." THEN BEGIN
                                        ERROR('Receipt Number already utilised within the System by Application No.' + FORMAT(Apps."Application No."));
                                    END;
                                UNTIL Apps.NEXT = 0;
                            END;
                        END
                        ELSE//record not located within the database
                          BEGIN
                            ERROR('Receipt Number not located within Valid Receipts');
                        END;

                    end;
                }
                field("Refrence No"; Rec."Refrence No")
                {
                }
                field(Cohort; Rec.Cohort)
                {
                    Caption = 'Year/Cohort(*)';
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field(Campus; Rec.Campus)
                {
                    Caption = 'Campus(*)';
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("Academic Year"; Rec."Academic Year")
                {
                    Editable = false;
                }
                field("Gurdian Name"; Rec."Gurdian Name")
                {
                }
                field("Gurdian Relationship"; Rec."Gurdian Relationship")
                {
                }
                field("Gurdian Contacts"; Rec."Gurdian Contacts")
                {
                }
                field("Provisional Admission"; Rec."Provisional Admission")
                {
                }
                group("Personal Details")
                {
                    field(Title; Rec.Title)
                    {
                    }
                    field(Surname; Rec.Surname)
                    {
                        Caption = 'Surname(*)';
                        Style = Strong;
                        StyleExpr = TRUE;
                    }
                    field("Other Names"; Rec."Other Names")
                    {
                    }
                    field("Date Of Birth"; Rec."Date Of Birth")
                    {

                        trigger OnValidate()
                        begin
                            /*Display the age of the user*/
                            Age := GetAge(Rec."Date Of Birth");

                        end;
                    }
                    // field(Age; Rec.Age)
                    // {
                    //     Editable = false;
                    // }
                    field(Gender; Rec.Gender)
                    {
                    }
                    field("Marital Status"; Rec."Marital Status")
                    {
                    }
                    field(Nationality; Rec.Nationality)
                    {
                        Caption = 'Nationality';

                        trigger OnValidate()
                        begin
                            /*Get the name of the country of nationality*/
                            NationalityName := GetCountry(Rec.Nationality);

                        end;
                    }
                    // field(NationalityName; Rec.NationalityName)
                    // {
                    //     Editable = false;
                    // }//todo
                    field("ID Number"; Rec."ID Number")
                    {
                        Caption = 'Birth Cert/Passport/KNEC No./ID Number(*)';

                        trigger OnValidate()
                        begin

                            AppRec.RESET;
                            AppRec.SETRANGE(AppRec."ID Number", Rec."ID Number");
                            IF AppRec.FIND('-') THEN ERROR('The ID Number Already Exists');


                        end;
                    }
                    field("County Code"; Rec."County Code")
                    {
                    }
                    field(Provinces; Rec.Provinces)
                    {
                        Editable = false;
                    }
                    field("Payments By"; Rec."Payments By")
                    {
                        Caption = 'Payments By(*)';
                        Style = Strong;
                        StyleExpr = TRUE;
                    }
                }
                group("Correspondence Address")
                {
                    field("Address for Correspondence1"; Rec."Address for Correspondence1")
                    {
                        Caption = 'Address1';
                    }
                    field("Address for Correspondence2"; Rec."Address for Correspondence2")
                    {
                        Caption = 'Town';
                    }
                    field("Post Code"; Rec."Post Code")
                    {
                    }
                    field(City; Rec.City)
                    {
                    }
                    field("Telephone No. 1"; Rec."Telephone No. 1")
                    {
                        Caption = 'Mobile No.(*)';
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                    }
                    field("Telephone No. 2"; Rec."Telephone No. 2")
                    {
                        Caption = 'Guardian No.';
                    }
                    field("Email Address"; Rec."Email Address")
                    {
                    }
                }
                group("Course Choices")
                {
                    field("First Choice Course"; Rec."First Choice Course")
                    {
                        Caption = 'First Choice Course(*)';
                        Style = Unfavorable;
                        StyleExpr = TRUE;

                        trigger OnValidate()
                        begin

                            /*Display the name of the programme*/
                            //DegreeName1:=GetDegree("First Degree Choice");
                            recProgramme.RESET;
                            IF recProgramme.GET(REC."First Choice Course") THEN BEGIN
                                DegreeName1 := recProgramme.Description;
                                REC.Faculty1 := recProgramme.Department;
                                FacultyName1 := GetFaculty(REC."First Choice Course");
                            END;

                        end;
                    }
                    // field(DegreeName1; Rec.DegreeName1)
                    // {
                    //     Editable = false;
                    // }
                    field("Second Choice Course"; Rec."Second Choice Course")
                    {

                        trigger OnValidate()
                        begin
                            DegreeName2 := GetDegree(Rec."Second Choice Course");
                        end;
                    }
                    // field(DegreeName2; Rec.DegreeName2)
                    // {
                    //     Editable = false;
                    // }
                    field("Work Experience (Years)"; Rec."Work Experience (Years)")
                    {
                    }
                    field("Mode of Study"; Rec."Mode of Study")
                    {
                        Caption = 'Mode of Study(*)';
                        Style = Unfavorable;
                        StyleExpr = TRUE;
                    }
                    field("User Name"; Rec."User Name")
                    {
                    }
                    field(Email; Rec.Email)
                    {
                    }
                    field("Application Fee Excepted"; Rec."Application Fee Excepted")
                    {
                        Visible = false;
                    }
                    field(Confirmed; Rec.Confirmed)
                    {
                        Visible = false;
                    }
                    field("Admissible Status"; Rec."Admissible Status")
                    {
                        Caption = 'Admissible Status(*)';
                        Style = StrongAccent;
                        StyleExpr = TRUE;
                    }
                }
            }
            field("Application Fee Excep Reason"; Rec."Application Fee Excep Reason")
            {
                Style = Unfavorable;
                StyleExpr = TRUE;
            }
            group("Academic Background")
            {
                field("Former School Code"; Rec."Former School Code")
                {
                    Caption = 'Former School';

                    trigger OnValidate()
                    begin
                        /*Display the name of the former school*/
                        FormerSchoolName := getFormerSchool(Rec."Former School Code");

                    end;
                }
                field("Year of Examination"; Rec."Year of Examination")
                {
                }
                field("Examination Body"; Rec."Examination Body")
                {
                }
                field(Examination; Rec.Examination)
                {

                    trigger OnValidate()
                    begin
                        GetCurrRecord;
                    end;
                }
                field("A Level"; Rec."A Level")
                {
                }
                field("Mean Grade Acquired"; Rec."Mean Grade Acquired")
                {
                }
                field("Points Acquired"; Rec."Points Acquired")
                {
                    Editable = false;
                }
                field("Principal Passes"; Rec."Principal Passes")
                {
                }
                field("Subsidiary Passes"; Rec."Subsidiary Passes")
                {
                }
                part(AppAcc; "Application Form Academic")
                {
                    SubPageLink = "Application No." = FIELD("Application No.");
                }
            }
            part("Professional & Other Qualification"; "Application Form Qualification")
            {
                Caption = 'Professional & Other Qualification';
                SubPageLink = "Application No." = FIELD("Application No.");
            }
            part("Employment History"; "Application Form Employment")
            {
                Caption = 'Employment History';
                SubPageLink = "Application No." = FIELD("Application No.");
            }
            part(Charges; "Application Receipt Lines")
            {
                Caption = 'Charges';
                SubPageLink = Application = FIELD("Application No.");
            }
        }
        area(factboxes)
        {
            // systempart(AppAtt; "Application Form Academic Ref1")
            // {
            //     Editable = false;
            //     SubPageLink = "Document No." = FIELD("Application No.");
            //     Visible = true;
            // }//todo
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
                    PromotedIsBig = true;
                    RunObject = Page "Application Form Academic";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Professional Qualifications")
                {
                    Caption = 'Professional Qualifications';
                    Image = ProfileCalender;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Employment History")
                {
                    Caption = 'Employment History';
                    Image = Employee;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page "Application Form Employment";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Academic Referees")
                {
                    Caption = 'Academic Referees';
                    Image = CustomerContact;
                    Promoted = true;
                    PromotedIsBig = true;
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
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Image = Approval;

                    trigger OnAction()
                    begin
                        DocumentType := DocumentType::Admission;
                        //ApprovalEntries.Setfilters(DATABASE::Table39005841, DocumentType, REC."Application No.");
                        // ApprovalEntries.RUN;
                    end;
                }
                action(sendApproval)
                {
                    Caption = 'Send A&to Committee';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin

                        /*Send the current record to the department approval stage*/
                        IF CONFIRM('Send to the Committee?', TRUE) = FALSE THEN BEGIN EXIT END;
                        Rec.TESTFIELD("Admissible Status");
                        Rec.Status := Rec.Status::"Department Approved";
                        REC."HOD User ID" := USERID;
                        REC."HOD Date" := TODAY;
                        REC."HOD Time" := TIME;
                        Rec.MODIFY;
                        MESSAGE('The Application has been sent to the Committee');

                    end;
                }
                action(cancellsApproval)
                {
                    Caption = 'Cancel Approval';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        DocType := DocType::"Student Applications";
                        showmessage := TRUE;
                        ManualCancel := TRUE;
                        CLEAR(tableNo);
                        // tableNo := DATABASE::Table39005841;
                        //IF ApprovalMgt.CancelApproval(tableNo,DocType,"Application No.",showmessage,ManualCancel) THEN;
                    end;
                }
                action(ExemptAppFee)
                {
                    Caption = 'Exempt Application Fee';
                    Image = Allocate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin
                        IF CONFIRM('Do you really want to exempt the student?') THEN BEGIN
                            Rec.TESTFIELD("Application Fee Excep Reason");
                            IF recProgramme.GET(REC."First Choice Course") THEN recProgramme.TESTFIELD(recProgramme."Exempt Application Fee", TRUE);
                            REC."Application Fee Excepted" := TRUE;
                            REC.Status := REC.Status::Department;
                            REC."Receipt Slip No." := 'Excempted';
                            REC."Exempted By UserID" := USERID;
                            Rec.MODIFY;
                        END;
                        CurrPage.CLOSE;
                    end;
                }
                action(RevokeExemptionOfAppFee)
                {
                    Caption = 'Revoke Exemption of Application Fee';
                    Image = Stop;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                    begin

                        IF CONFIRM('Do you really want to Revoke exemption the student?') THEN BEGIN
                            Rec.TESTFIELD("Application Fee Excep Reason");
                            REC."Application Fee Excepted" := FALSE;
                            // Status:=Status::Department;
                            REC."Receipt Slip No." := '';
                            Rec.MODIFY;
                        END;
                    end;
                }
                action(ProcessApp)
                {
                    Caption = 'Process Application';
                    Image = PrepaymentPost;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        showmessage: Boolean;
                        ManualCancel: Boolean;
                        State: Option Open,"Pending Approval",Cancelled,Approved;
                        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,TransportRequest,Maintenance,Fuel,ImporterExporter,"Import Permit","Export Permit",TR,"Safari Notice","Student Applications","Water Research","Consultancy Requests","Consultancy Proposals","Meals Bookings","General Journal","Student Admissions","Staff Claim",KitchenStoreRequisition,"Leave Application","Staff Advance","Staff Advance Accounting";
                        tableNo: Integer;
                        AdmissionLetterRpt: Report "Admission Letter-Provisional";
                        AdmissionFormHeaderRec: Record "Application Form Header";
                        //SMTP: Record 409;
                        FileName: Text;
                        Body: Text;
                        FilePath: Text;
                        Subject: Text;
                    //SMTPMail: Codeunit "400";
                    begin
                        /*Set the range for the AppRecords*/
                        Apps.RESET;
                        Apps.SETRANGE(Apps."Application No.", REC."Application No.");
                        Apps.SETFILTER(Apps.Status, 'Department Approved');
                        IF Apps.FIND('-') THEN BEGIN
                            IF CONFIRM('Do you want to process the application?', TRUE) = FALSE THEN BEGIN EXIT END;
                            /*Get the new code*/
                            AppSetup.RESET;
                            AppSetup.GET();
                            NewCode := NoSeriesMgt.GetNextNo(AppSetup."Summary Application Nos.", 0D, TRUE);

                            /*Loop thru the AppRecords updating the status to Academic Division*/
                            REPEAT
                                Apps."Batch No." := NewCode;
                                Apps."Batch Date" := TODAY;
                                Apps."Batch Time" := TIME;
                                Apps.Status := Apps.Status::"Provisional Admission";
                                Applicant := Apps."Application No.";
                                TransferToAdmission();
                                Apps.MODIFY;

                            UNTIL Apps.NEXT = 0;
                            AppBatch.RESET;
                            AppBatch.INIT;
                            AppBatch."Batch No." := NewCode;
                            AppBatch."Batch Date" := TODAY;
                            AppBatch."Batch Time" := TIME;
                            AppBatch.INSERT;

                            //Replication
                            tableNo := 50038;
                            //TODOCustom_Log.Insert_Rec(tableNo, 'Batch No.=' + NewCode, 'INS');

                            /*Alert the user that the applications have been moved to a particular batch*/
                            MESSAGE('The Selected Applications have been moved to Admissions');
                        END;

                        //Send Letter
                        GenSetup.GET;

                        IF GenSetup."Auto Send Application Letter" THEN BEGIN

                            AdmissionFormHeaderRec.RESET;
                            AdmissionFormHeaderRec.SETRANGE("Application No.", REC."Application No.");
                            IF AdmissionFormHeaderRec.FINDFIRST THEN BEGIN
                                /*  Rec.TESTFIELD("Email Address");
                                 FileName := REC.Surname + '_ProvisionalAdmission_Letter.pdf';
                                 FilePath := 'C:\Admission\' + FileName;
                                 AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
                                 IF FILE.EXISTS(FilePath) THEN
                                     FILE.ERASE(FilePath);
                                 AdmissionLetterRpt.SAVEASPDF(FilePath);

                                 Subject := 'Admission Letter for -' + REC.Surname + '' + REC."Other Names";
                                 SMTP.GET;
                                 //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                                 SMTPMail.CreateMessage('KCA', SMTP."User ID", REC."Email Address", Subject, '', TRUE);
                                 //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')

                                 SMTPMail.AppendBody('Dear' + ' ' + REC.Surname + ',');
                                 SMTPMail.AppendBody('<br><br>');
                                 Body := 'Herein, Please find  attached provisional  admission letter';
                                 SMTPMail.AppendBody(Body);
                                 SMTPMail.AppendBody('<br><br>');
                                 SMTPMail.AppendBody('Thank you.');
                                 SMTPMail.AppendBody('<br><br>');
                                 SMTPMail.AppendBody('Regards,');
                                 SMTPMail.AppendBody('<br><br>');
                                 SMTPMail.AppendBody('Student Affairs Department');
                                 SMTPMail.AppendBody('<br><br>');
                                 SMTPMail.AppendBody('<br><br>');
                                 SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
                                 SMTPMail.AddAttachment(FilePath, FileName);
                                 SMTPMail.Send;
                                 AdmissionFormHeaderRec."Admission Letter Sent" := TRUE;
                                 AdmissionFormHeaderRec.MODIFY;
                                 MESSAGE('Provisional Admission Letter successfully sent'); */// TODO
                            END;
                        END;


                        CurrPage.CLOSE;

                    end;
                }
                action("Print Application Form")
                {
                    Image = ApplicationWorksheet;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        AppRec.SETFILTER(AppRec."Application No.", REC."Application No.");
                        REPORT.RUN(50110, TRUE, TRUE, AppRec);
                    end;
                }
                action(Send)
                {
                    Caption = 'Send Provisional Admission Letter';
                    Image = SendEmailPDF;
                    Promoted = true;

                    trigger OnAction()
                    var
                        AdmissionLetterRpt: Report "Admission Letter-Provisional";
                        AdmissionFormHeaderRec: Record "Application Form Header";
                        //SMTP: Record 409;
                        FileName: Text;
                        Body: Text;
                        FilePath: Text;
                        Subject: Text;
                    //SMTPMail: Codeunit "400";
                    begin
                        GenSetup.GET;

                        IF GenSetup."Auto Send Application Letter" THEN BEGIN

                            AdmissionFormHeaderRec.RESET;
                            AdmissionFormHeaderRec.SETRANGE("Application No.", REC."Application No.");
                            IF AdmissionFormHeaderRec.FINDFIRST THEN BEGIN
                                /*   Rec.TESTFIELD("Email Address");
                                  FileName := REC.Surname + '_ProvisionalAdmission_Letter.pdf';
                                  FilePath := 'C:\Admission\' + FileName;
                                  AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
                                  IF FILE.EXISTS(FilePath) THEN
                                      FILE.ERASE(FilePath);
                                  AdmissionLetterRpt.SAVEASPDF(FilePath);

                                  Subject := 'Admission Letter for -' + REC.Surname + '' + REC."Other Names";
                                  SMTP.GET;
                                  //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                                  SMTPMail.CreateMessage('KCA', SMTP."User ID", REC."Email Address", Subject, '', TRUE);
                                  //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')

                                  SMTPMail.AppendBody('Dear' + ' ' + REC.Surname + ',');
                                  SMTPMail.AppendBody('<br><br>');
                                  Body := 'Herein, Please find  attached provisional  admission letter';
                                  SMTPMail.AppendBody(Body);
                                  SMTPMail.AppendBody('<br><br>');
                                  SMTPMail.AppendBody('Thank you.');
                                  SMTPMail.AppendBody('<br><br>');
                                  SMTPMail.AppendBody('Regards,');
                                  SMTPMail.AppendBody('<br><br>');
                                  SMTPMail.AppendBody('Student Affairs Department');
                                  SMTPMail.AppendBody('<br><br>');
                                  SMTPMail.AppendBody('<br><br>');
                                  SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
                                  SMTPMail.AddAttachment(FilePath, FileName);
                                  SMTPMail.Send;
                                  AdmissionFormHeaderRec."Admission Letter Sent" := TRUE;
                                  AdmissionFormHeaderRec.MODIFY;
                                  MESSAGE('Provisional Admission Letter successfully sent'); */ //TODO
                            END;
                        END;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetCurrRecord;
    end;

    trigger OnInit()
    begin
        PrincipalPassesVisible := TRUE;
        SubsidiaryPassesVisible := TRUE;
        MeanGradeAcquiredVisible := TRUE;
        PointsAcquiredVisible := TRUE;
        DegreeName1 := '';
        DegreeName2 := '';
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        GetCurrRecord;
    end;

    var
        DegreeName1: Text[200];
        DegreeName2: Text[200];
        FacultyName1: Text[200];
        FacultyName2: Text[200];
        NationalityName: Text[200];
        CountryOfOriginName: Text[200];
        Age: Text[200];
        FormerSchoolName: Text[200];
        CustEntry: Record "Cust. Ledger Entry";
        Apps: Record "Application Form Header";
        recProgramme: Record Programme;
        FirstChoiceSemesterName: Text[200];
        FirstChoiceStageName: Text[200];
        SecondChoiceSemesterName: Text[200];
        SecondChoiceStageName: Text[200];
        
        PrincipalPassesVisible: Boolean;
        
        SubsidiaryPassesVisible: Boolean;
        
        MeanGradeAcquiredVisible: Boolean;
        
        PointsAcquiredVisible: Boolean;
        
        "Mean Grade AcquiredVisible": Boolean;
        
        "Points AcquiredVisible": Boolean;
        Text19076066: Label 'Personal Details';
        Text19060472: Label 'Degree Choices';
        Text19037194: Label 'Academic Background';
        UserMgt: Codeunit "User Setup Management BR";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,Admission;
        //ApprovalEntries: Page "Approval Entries";
        AppSetup: Record "Application Setup";
        UserRespCenter: Code[20];
        Prog: Record Programme;
        AppBatch: Record "Application Form Batch";
        IntC: Integer;
        NewCode: Code[20];
        AdminSetup: Record "Admissions Number Setup";
        NoSeriesMgt: Codeunit "No. Series";
        NewAdminCode: Code[20];
        Admissions: Record "Admission Form Header";
        ApplicationSubject: Record "Application Form Academic";
        AdmissionSubject: Record "Admission Form Academic";
        LineNo: Integer;
        PrintAdmission: Boolean;
        AppRec: Record "Application Form Header";
        Applicant: Code[20];
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        GenSetup: Record "General Set-Up";

    procedure GetCountry(var CountryCode: Code[20]) CountryName: Text[30]
    var
        Country: Record 9;
    begin
        /*This function gets the country name from the database and returns the resultant string value*/
        Country.RESET;
        IF Country.GET(CountryCode) THEN BEGIN
            CountryName := Country.Name;
        END
        ELSE BEGIN
            CountryName := '';
        END;

    end;

    procedure GetAge(var StartDate: Date) AgeText: Text[200]
    var
        HrDates: Codeunit "HR Dates";
    begin
        /*This function gets the age of the applicant and returns the resultant age to the calling client*/
        AgeText := '';
        IF StartDate = 0D THEN BEGIN StartDate := TODAY END;
        AgeText := HrDates.DetermineAge(StartDate, TODAY);

    end;

    procedure GetDegree(var DegreeCode: Code[20]) DegreeName: Text[200]
    var
        Programme: Record Programme;
    begin
        /*This function gets the programme name and returns the resultant string*/
        Programme.RESET;
        IF Programme.GET(DegreeCode) THEN BEGIN
            DegreeName := Programme.Description;
        END
        ELSE BEGIN
            DegreeName := '';
        END;

    end;

    procedure GetFaculty(var DegreeCode: Code[20]) FacultyName: Text[200]
    var
        Programme: Record Programme;
        DimVal: Record "Dimension Value";
    begin
        /*The function gets and returns the faculty name to the calling client*/
        FacultyName := '';
        Programme.RESET;
        IF Programme.GET(DegreeCode) THEN BEGIN
            DimVal.RESET;
            DimVal.SETRANGE(DimVal."Dimension Code", 'COURSE');
            //DimVal.SETRANGE(DimVal.Code,Programme."School Code");
            IF DimVal.FIND('-') THEN BEGIN
                FacultyName := DimVal.Name;
            END;
        END;

    end;

    procedure getFormerSchool(var FormerSchoolCode: Code[20]) FormerSchoolName: Text[200]
    begin
        /*This function gets the description of the former school and returns the result to the calling client*/
        /*FormerSchool.RESET;
        FormerSchoolName:='';
        IF FormerSchool.GET(FormerSchoolCode) THEN
          BEGIN
            FormerSchoolName:=FormerSchool.Description;
          END;
        */

    end;

    procedure GetStageName(var StageCode: Code[20]) StageName: Text[200]
    var
        Stage: Record "Programme Stages";
    begin
        Stage.RESET;
        Stage.SETRANGE(Stage.Code, StageCode);
        IF Stage.FIND('-') THEN BEGIN
            StageName := Stage.Description;
        END;
    end;

    procedure GetSemesterName(var SemesterCode: Code[20]) SemesterName: Text[200]
    var
        Semester: Record Semester;
    begin
        Semester.RESET;
        Semester.SETRANGE(Semester.Code, SemesterCode);
        IF Semester.FIND('-') THEN BEGIN
            SemesterName := Semester.Description;
        END;
    end;

    procedure GetAcademicYear()
    begin
        IF AppSetup.GET() THEN BEGIN
            REC."Academic Year" := AppSetup."Current Academic Year"
        END;
    end;

    procedure "Send To Admission"()
    begin
        /*Set the range for the RECords*/
        Apps := Rec;
        IF Apps.FIND('-') THEN BEGIN
            /*Check if any RECords have been selected*/
            IF Apps.COUNT = 0 THEN BEGIN
                ERROR('No Application Forms selected for Processing');
            END;
        END
        ELSE BEGIN
            ERROR('No Application Forms selected for Processing');
        END;
        //IF CONFIRM('A Total of ' +FORMAT(Apps.COUNT) + ' are about to be Processed.Continue?',TRUE)=FALSE THEN BEGIN EXIT END;
        /*Get the new code*/
        AppSetup.RESET;
        AppSetup.GET();
        // NewCode:=NoSeriesMgt.GetNextNo(AppSetup."Summary Application Nos.",0D,TRUE);

        /*Loop thru the RECords updating the status to Academic Division*/
        REPEAT
            Apps."Batch No." := NewCode;
            Apps."Batch Date" := TODAY;
            Apps."Batch Time" := TIME;
            Apps.Status := Apps.Status::"Provisional Admission";
            // Apps.Status:=Apps.Status::"Admission Board";
            Applicant := Apps."Application No.";
            TransferToAdmission();
            Apps.MODIFY;
        UNTIL Apps.NEXT = 0;
        AppBatch.RESET;
        AppBatch.INIT;
        AppBatch."Batch No." := NewCode;
        AppBatch."Batch Date" := TODAY;
        AppBatch."Batch Time" := TIME;
        AppBatch.INSERT;
        Apps.RESET;
        /*
        Apps.SETFILTER(Apps.Status,'Department Approved');
        Apps.SETRANGE(Apps.Select,TRUE);
        IF Apps.FIND('-') THEN
          BEGIN
          REPEAT
          applicant:="Application No.";
          TransferToAdmission();
          UNTIL Apps.NEXT=0;
        END;
        */
        /*Alert the user that the applications have been moved to a particular batch*/
        MESSAGE('The Selected Applications have been moved to Admissions');

    end;

    local procedure GetCurrRecord()
    begin
        xRec := Rec;
        Age := GetAge(Rec."Date Of Birth");
        NationalityName := GetCountry(Rec.Nationality);
        CountryOfOriginName := GetCountry(REC."Country of Origin");
        DegreeName1 := GetDegree(REC."First Choice Course");
        DegreeName2 := GetDegree(Rec."Second Choice Course");
        FacultyName1 := GetFaculty(REC."First Choice Course");
        FacultyName2 := GetFaculty(REC."Second Choice Course");
        IF (REC.Examination = REC.Examination::KCSE) OR (REC.Examination = REC.Examination::KCE) OR (REC.Examination = REC.Examination::EACE) THEN BEGIN
            PrincipalPassesVisible := FALSE;
            SubsidiaryPassesVisible := FALSE;
            MeanGradeAcquiredVisible := TRUE;
            PointsAcquiredVisible := TRUE;
        END
        ELSE BEGIN
            PrincipalPassesVisible := TRUE;
            SubsidiaryPassesVisible := TRUE;
            MeanGradeAcquiredVisible := FALSE;
            PointsAcquiredVisible := FALSE;
        END;
    end;

    procedure Testfields()
    begin
        //
        Rec.TESTFIELD("Application Date");
        Rec.TESTFIELD("Date Of Receipt Slip");
        //TESTFIELD("Intake Code");
        //TESTFIELD("Knew University Thru");
        //TESTFIELD("Issued Date");
        Rec.TESTFIELD("Settlement Type");
        Rec.TESTFIELD("Academic Year");
        Rec.TESTFIELD("Programme Level");
        Rec.TESTFIELD("Address for Correspondence1");
        //TESTFIELD("First Degree Choice");
        Rec.TESTFIELD("First Choice Stage");
        Rec.TESTFIELD("First Choice Semester");
        //Personal Details
        Rec.TESTFIELD(Surname);
        Rec.TESTFIELD("Other Names");
        Rec.TESTFIELD("Date Of Birth");
        //TESTFIELD(Gender);
        Rec.TESTFIELD(Nationality);
        //TESTFIELD(Salutation);
        Rec.TESTFIELD("ID Number");
        //TESTFIELD("Marital Status");
    end;

    procedure TransferToAdmission()
    begin
        /*This function transfers the fieldsin the application to the fields in the admissions table*/
        /*Get the new admission code for the selected application*/
        IF AppRec.GET(Applicant) THEN BEGIN
            AdminSetup.RESET;
            AdminSetup.SETRANGE(AdminSetup.Degree, REC."Admitted Course");
            AdminSetup.SETRANGE(AdminSetup.Campus, REC.Campus);
            /*
            IF AdminSetup.FIND('-') THEN
              BEGIN
                NewAdminCode:=NoSeriesMgt.GetNextNo(AdminSetup."No. Series",0D,TRUE);
                //NewAdminCode:=AdminSetup.Prefix + '-' +NewAdminCode+ '-' + AdminSetup.Year;
                NewAdminCode:=AdminSetup.Prefix + '-' +NewAdminCode;
              END
            ELSE
              BEGIN
                ERROR('The Admission Number Setup For Programme ' +FORMAT("Admitted Course") + ' Does Not Exist');
              END;
            */
            /*Get the AppRecord and transfer the details to the admissions database*/

            WITH Admissions DO BEGIN
                /*Transfer the details into the admission database table*/

                IF Admissions.GET(AppRec."Application No.", AppRec."Application No.") THEN DELETE;
                INIT;
                "Admission No." := AppRec."Application No.";
                VALIDATE("Admission No.");
                Date := TODAY;
                "Application No." := AppRec."Application No.";
                // "Admission Type":="Admission Type"::Direct;
                "Academic Year" := AppRec."Academic Year";
                Surname := AppRec.Surname;
                "Other Names" := AppRec."Other Names";
                "Degree Admitted To" := AppRec."Admitted Course";
                VALIDATE("Degree Admitted To");
                "Date Of Birth" := AppRec."Date Of Birth";
                Gender := AppRec.Gender;
                "Marital Status" := AppRec."Marital Status";
                Nationality := AppRec.Nationality;
                "Correspondence Address 1" := AppRec."Address for Correspondence1";
                "Correspondence Address 2" := AppRec."Address for Correspondence2";
                "Correspondence Address 3" := AppRec."Address for Correspondence3";
                "Telephone No. 1" := AppRec."Telephone No. 1";
                "Telephone No. 2" := AppRec."Telephone No. 2";
                "Former School Code" := AppRec."Former School Code";
                "Index Number" := AppRec."Index Number";
                "Stage Admitted To" := AppRec."Admitted To Stage";
                "Semester Admitted To" := AppRec."Admitted Semester";
                "Settlement Type" := AppRec."Settlement Type";
                Title := AppRec.Title;
                "Student Posting Group" := 'STUDent';
                County := AppRec."County Code";
                "Gurdian Name" := AppRec."Gurdian Name";
                "Gurdian Contacts" := AppRec."Gurdian Contacts";
                "Gurdian Relationship" := AppRec."Gurdian Relationship";
                "Government Sponsered?" := AppRec."Government Sponsered?";
                "Provisional Admission" := AppRec."Provisional Admission";
                "End of Provisional" := AppRec."End of Provisional";

                INSERT();
                AppRec."Admission No" := Admissions."Admission No.";

                //Replication
                TableNo := 50040;
                //TODO Custom_Log.Insert_Rec(TableNo, '"Admission No."=' + AppRec."Application No." + ',Application No.=' + AppRec."Application No.", 'INS');

                // AppRec."Batch No.":=
            END;
            /*Get the subject details and transfer the  same to the admissions subject*/
            ApplicationSubject.RESET;
            ApplicationSubject.SETRANGE(ApplicationSubject."Application No.", AppRec."Application No.");
            IF ApplicationSubject.FIND('-') THEN BEGIN
                /*Get the last number in the admissions table*/
                AdmissionSubject.RESET;
                IF AdmissionSubject.FIND('+') THEN BEGIN
                    LineNo := AdmissionSubject."Line No.";
                END
                ELSE BEGIN
                    LineNo := 0;
                END;

                /*Insert the new AppRecords into the database table*/
                REPEAT
                    WITH AdmissionSubject DO BEGIN
                        INIT;
                        "Line No." := LineNo + 1;
                        "Admission No." := NewAdminCode;
                        "Subject Code" := ApplicationSubject."Subject Code";
                        Grade := Grade;
                        INSERT();
                        LineNo := LineNo + 1;
                        //Replication
                        TableNo := 50041;
                        //TODO Custom_Log.Insert_Rec(TableNo, 'Line No=' + FORMAT(LineNo + 1)+ ',"Admission No."=' + NewAdminCode, 'INS');

                    END;
                UNTIL ApplicationSubject.NEXT = 0;
            END;
            /*Insert the medical conditions into the admission database table containing the medical condition
            MedicalCondition.RESET;
            MedicalCondition.SETRANGE(MedicalCondition.Mandatory,TRUE);
            IF MedicalCondition.FIND('-') THEN
              BEGIN
                {Get the last line number from the medical condition table for the admissions module}
                AdmissionMedical.RESET;
                IF AdmissionMedical.FIND('+') THEN
                  BEGIN
                    LineNo:=AdmissionMedical."Line No.";
                  END
                ELSE
                  BEGIN
                    LineNo:=0;
                  END;
                AdmissionMedical.RESET;
                {Loop thru the medical conditions}
                REPEAT
                  AdmissionMedical.INIT;
                    AdmissionMedical."Line No.":=LineNo+ 1;
                    AdmissionMedical."Admission No.":= NewAdminCode;
                    AdmissionMedical."Medical Condition Code":=MedicalCondition.Code;
                  AdmissionMedical.INSERT();
                    LineNo:=LineNo +1;
                UNTIL MedicalCondition.NEXT=0;
              END;
            {Insert the details into the family table}
            MedicalCondition.RESET;
            MedicalCondition.SETRANGE(MedicalCondition.Mandatory,TRUE);
            MedicalCondition.SETRANGE(MedicalCondition.Family,TRUE);
            IF MedicalCondition.FIND('-') THEN
              BEGIN
                {Get the last number in the family table}
                AdmissionFamily.RESET;
                IF AdmissionFamily.FIND('+') THEN
                  BEGIN
                    LineNo:=AdmissionFamily."Line No.";
                  END
                ELSE
                  BEGIN
                    LineNo:=0;
                  END;
                REPEAT
                  AdmissionFamily.INIT;
                    AdmissionFamily."Line No.":=LineNo + 1;
                    AdmissionFamily."Medical Condition Code":=MedicalCondition.Code;
                    AdmissionFamily."Admission No.":= NewAdminCode ;
                  AdmissionFamily.INSERT();
                  LineNo:=LineNo +1;
                UNTIL MedicalCondition.NEXT=0;
              END;

            {Insert the immunization details into the database}
            Immunization.RESET;
            Immunization.SETRANGE(Immunization.Mandatory,TRUE);
            IF Immunization.FIND('-') THEN
              BEGIN
                {Get the last line number from the database}
                AdmissionImmunization.RESET;
                IF AdmissionImmunization.FIND('+') THEN
                  BEGIN
                    LineNo:=AdmissionImmunization."Line No.";
                  END
                ELSE
                  BEGIN
                    LineNo:=0;
                  END;
               {loop thru the immunizations table adding the details into the admissions table for immunizations}
               REPEAT
                AdmissionImmunization.INIT;
                  AdmissionImmunization."Line No.":=LineNo + 1;
                  AdmissionImmunization."Admission No.":= NewAdminCode ;
                  AdmissionImmunization."Immunization Code":=Immunization.Code;
                AdmissionImmunization.INSERT();
               UNTIL Immunization.NEXT=0;
              END;*/
        END;
        /*Check if the user is to print*/
        IF PrintAdmission = TRUE THEN BEGIN
            REPORT.RUN(52404, TRUE, TRUE, Admissions)
        END;

    end;
}

