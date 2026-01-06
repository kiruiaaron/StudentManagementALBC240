page 51523011 "Paid Applications List"
{
    CardPageID = "Paid Application Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "Application Form Header";
    SourceTableView = WHERE("Receipt Slip No." = FILTER(<> ''),
                            Status = FILTER("Department Approved"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select; Rec.Select)
                {
                    Visible = false;
                }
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
                field("First Choice Course"; Rec."First Choice Course")
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Nationality; Rec.Nationality)
                {
                }
                field(Cohort; Rec.Cohort)
                {
                }
                field("Country of Origin"; Rec."Country of Origin")
                {
                }
                field("Address for Correspondence1"; Rec."Address for Correspondence1")
                {
                }
                field("Address for Correspondence2"; Rec."Address for Correspondence2")
                {
                }
                field("Email Address"; Rec."Email Address")
                {
                }
                field(Email; Rec.Email)
                {
                    Caption = 'Personal Email';
                }
                field("Address for Correspondence3"; Rec."Address for Correspondence3")
                {
                }
                field("Telephone No. 1"; Rec."Telephone No. 1")
                {
                }
                field("Telephone No. 2"; Rec."Telephone No. 2")
                {
                }
                field("Receipt Slip No."; Rec."Receipt Slip No.")
                {
                }
                field("Application Form Receipt No."; Rec."Application Form Receipt No.")
                {
                }
                field("Date of Receipt"; Rec."Date of Receipt")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Mode of Study"; Rec."Mode of Study")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Registered By"; Rec."Registered By")
                {
                }
                field("Former School"; Rec."Former School")
                {
                }
                field("Provisional Admission"; Rec."Provisional Admission")
                {
                }
                field("End of Provisional"; Rec."End of Provisional")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            // systempart(AppAtt; "Application Attachments")
            // {
            //     Editable = false;
            //     //TODOSubPageLink = "Document No." = FIELD("Application No.");
            //     Visible = true;
            // }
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
                    Promoted = false;
                    RunObject = Page "Application Form Academic";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Professional Qualifications")
                {
                    Caption = 'Professional Qualifications';
                    Image = ProfileCalender;
                    Promoted = false;
                    RunObject = Page "Application Form Qualification";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Employment History")
                {
                    Caption = 'Employment History';
                    Image = Employee;
                    Promoted = false;
                    RunObject = Page "Application Form Employment";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
                action("Academic Referees")
                {
                    Caption = 'Academic Referees';
                    Image = CustomerContact;
                    Promoted = false;
                    RunObject = Page "Application Form Academic Ref1";
                    //TODORunPageLink = Field2 = FIELD("Application No.");
                }
            }
        }
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("New Application")
                {
                    Image = New;
                    RunObject = Page "Application Form Header";
                }
                action(NewReceipt)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Create Receipt';
                    Image = NewReceipt;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    //RunObject = Page 39106934;
                    //RunPageLink = Field1 = FIELD("Application No.");
                    RunPageMode = Create;
                    ToolTip = 'Create a new application fee receipt';
                    Visible = false;
                }
                action("View Receipt")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'View Posted Receipt';
                    Image = PostedReceipt;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    RunObject = Page "Posted Application Receipts";
                    RunPageLink = Application = FIELD("Application No."),
                                  Posted = FILTER(true);
                    RunPageMode = View;
                    ToolTip = 'Create a new application fee receipt';
                }
                separator("Generate Reg. No")
                {
                    Caption = 'Generate Reg. No';
                }
                action(ExemptAppFee)
                {
                    Caption = 'Exempt Application Fee';
                    Image = Allocate;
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
                        IF CONFIRM('Do you really want to exempt the student?') THEN BEGIN
                            REC.TESTFIELD("Application Fee Excep Reason");
                            IF recProgramme.GET(REC."First Choice Course") THEN recProgramme.TESTFIELD(recProgramme."Exempt Application Fee", TRUE);
                            REC."Application Fee Excepted" := TRUE;
                            REC.Status := REC.Status::Department;
                            REC."Receipt Slip No." := 'Exempted';
                            REC."Exempted By UserID" := USERID;
                            Rec.MODIFY;
                        END;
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
                            REC.TESTFIELD("Application Fee Excep Reason");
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
                        // SMTP: Record 409;
                        FileName: Text;
                        Body: Text;
                        FilePath: Text;
                        Subject: Text;
                    //SMTPMail: Codeunit "400";
                    begin
                        /*Set the range for the AppRecords*/
                        /*Apps.RESET;
                        Apps.SETCURRENTKEY(Apps."Other Names");
                        Apps.SETFILTER(Apps.Status,'Department Approved');
                        Apps.SETRANGE(Apps.Select,TRUE);*/

                        CurrPage.SETSELECTIONFILTER(Apps);
                        IF Apps.FIND('-') THEN BEGIN
                            REC.TESTFIELD("Admissible Status");

                            /*Check if any AppRecords have been selected*/
                            IF Apps.COUNT = 0 THEN BEGIN
                                ERROR('No Application Forms selected for Processing');
                            END;
                        END
                        ELSE BEGIN
                            ERROR('No Application Forms selected for Processing');
                        END;
                        IF CONFIRM('A Total of ' + FORMAT(Apps.COUNT) + ' are about to be Processed.Continue?', TRUE) = FALSE THEN BEGIN EXIT END;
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
                            Apps.SendProvAdmissionLetter;
                            // Apps.Status:=Apps.Status::"Admission Board";

                            Apps."HOD User ID" := USERID;
                            Apps."HOD Date" := TODAY;
                            Apps."HOD Time" := TIME;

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
                        tableNo := 39106305;
                        // Custom_Log.Insert_Rec(tableNo, 'Batch No.=' + NewCode, 'INS');//TODO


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


                        //Send Letter
                        GenSetup.GET;

                        IF GenSetup."Auto Send Application Letter" THEN BEGIN

                            GenSetup.TESTFIELD("File Path");

                            AdmissionFormHeaderRec.RESET;
                            AdmissionFormHeaderRec.SETRANGE("Application No.", REC."Application No.");
                            IF AdmissionFormHeaderRec.FINDFIRST THEN BEGIN
                                // REC.TESTFIELD("Email Address");
                                // FileName := REC.Surname + '_ProvisionalAdmission_Letter.pdf';
                                // FilePath := GenSetup."File Path" + FileName;
                                // AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
                                // IF FILE.EXISTS(FilePath) THEN
                                //     FILE.ERASE(FilePath);
                                // AdmissionLetterRpt.SAVEASPDF(FilePath);

                                // Subject := 'Admission Letter for -' + REC.Surname + '' + REC."Other Names";
                                // SMTP.GET;
                                // //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                                // SMTPMail.CreateMessage('KCA', SMTP."User ID", "Email Address", Subject, '', TRUE);
                                // //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')

                                // SMTPMail.AppendBody('Dear' + ' ' + REC.Surname + ',');
                                // SMTPMail.AppendBody('<br><br>');
                                // Body := 'Herein, Please find  attached provisional  admission letter';
                                // SMTPMail.AppendBody(Body);
                                // SMTPMail.AppendBody('<br><br>');
                                // SMTPMail.AppendBody('Thank you.');
                                // SMTPMail.AppendBody('<br><br>');
                                // SMTPMail.AppendBody('Regards,');
                                // SMTPMail.AppendBody('<br><br>');
                                // SMTPMail.AppendBody('Student Affairs Department');
                                // SMTPMail.AppendBody('<br><br>');
                                // SMTPMail.AppendBody('<br><br>');
                                // SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
                                // SMTPMail.AddAttachment(FilePath, FileName);
                                // SMTPMail.Send;
                                // AdmissionFormHeaderRec."Admission Letter Sent" := TRUE;
                                // AdmissionFormHeaderRec.MODIFY;
                                // MESSAGE('Provisional Admission Letter successfully sent'); //TODO
                            END;
                        END;

                    end;
                }
            }
        }
    }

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
        
        "Principal PassesVisible": Boolean;
        
        "Subsidiary PassesVisible": Boolean;
        
        "Mean Grade AcquiredVisible": Boolean;
        
        "Points AcquiredVisible": Boolean;
        UserMgt: Codeunit "User Setup Management BR";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,Admission;
        ApprovalEntries: Page "Approval Entries";
        AppSetup: Record "Application Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Admissions: Record "Admission Form Header";
        ApplicationSubject: Record "Application Form Academic";
        AdmissionSubject: Record "Admission Form Academic";
        LineNo: Integer;
        PrintAdmission: Boolean;
        NewCode: Code[20];
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        Applicant: Code[20];
        AppRec: Record "Application Form Header";
        AdminSetup: Record "Admissions Number Setup";
        NewAdminCode: Code[20];
        AppBatch: Record "Application Form Batch";
        GenSetup: Record "General Set-Up";
        "Email Address": Record "Application Form Header";
        Email: Record "Application Form Header";
        "Online Application": Record "Application Form Header";
        ApplicationFormHeader: Record "Application Form Header";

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

    procedure GetAge(var StartDate: Date) AgeText: Text[200]
    var
        HrDates: Codeunit "HR Dates";
    begin
        /*This function gets the age of the applicant and returns the resultant age to the calling client*/
        AgeText := '';
        IF StartDate = 0D THEN BEGIN StartDate := TODAY END;
        AgeText := HrDates.DetermineAge(StartDate, TODAY);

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

    procedure GetCounty(var CountyCode: Code[20]) CountyName: Text[100]
    begin
        /*This function gets the county name from the database and returns the resultant string value
        CountySetup.RESET;
        CountySetup.SETRANGE(CountySetup."Title Code",CountyCode);
        CountySetup.SETRANGE(CountySetup.Category,CountySetup.Category::"6");
        IF CountySetup.FIND('-') THEN
          BEGIN
            CountyName:=CountySetup.Description;
          END
        ELSE
          BEGIN
            CountyName:='';
          END;*/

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
                "Student Posting Group" := 'STUDENT';
                County := AppRec."County Code";
                "Gurdian Name" := AppRec."Gurdian Name";
                "Gurdian Contacts" := AppRec."Gurdian Contacts";
                "Gurdian Relationship" := AppRec."Gurdian Relationship";
                "Government Sponsered?" := AppRec."Government Sponsered?";
                Campus := AppRec.Campus; // JKN CBSL 10th Sep 2021
                REC."Continuing Student No." := AppRec."Continuing Student No."; // JKN CBSL 5th July 2020
                "Provisional Admission" := AppRec."Provisional Admission";
                "End of Provisional" := AppRec."End of Provisional";

                INSERT();
                AppRec."Admission No" := Admissions."Admission No.";

                //Replication
                TableNo := 50040;
                //Custom_Log.Insert_Rec(TableNo, '"Admission No."=' + AppRec."Application No."+ ',Application No.=' + AppRec."Application No.", 'INS');//TODO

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
                        //Custom_Log.Insert_Rec(TableNo, 'Line No=' + FORMAT(LineNo + 1) + ',"Admission No."=' + NewAdminCode, 'INS');//TODO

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
              END;*///todo
        END;
        /*Check if the user is to print*/
        IF PrintAdmission = TRUE THEN BEGIN
            REPORT.RUN(52404, TRUE, TRUE, Admissions)
        END;

    end;
}

