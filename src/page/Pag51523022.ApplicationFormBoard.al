
page 51523022 "Application Form Board"
{
    Editable = false;
    PageType = Document;
    SourceTable = "Application Form Header";
    SourceTableView = WHERE(Status = CONST("Admission Board"));

    layout
    {
        area(content)
        {
            group("General Details")
            {
                field("Application No."; Rec."Application No.")
                {
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Application Form Receipt No."; Rec."Application Form Receipt No.")
                {
                    Caption = 'Receipt No.';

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
                }
                field(Campus; Rec.Campus)
                {
                    Caption = 'Campus(*)';
                }
                field("Academic Year"; Rec."Academic Year")
                {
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
                group("Personal Details")
                {
                    field(Title; Rec.Title)
                    {
                    }
                    field(Surname; Rec.Surname)
                    {
                        Caption = 'Surname(*)';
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
                    field("ID Number"; Rec."ID Number")
                    {
                        Caption = 'Birth Cert/Passport/KNEC No./ID Number(*)';
                    }
                    field("County Code"; Rec."County Code")
                    {
                    }
                    field("Payments By"; Rec."Payments By")
                    {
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
                    }
                    // field(DegreeName1; Rec.DegreeName1)
                    // {
                    // }//TODO
                    field("Second Choice Course"; Rec."Second Choice Course")
                    {
                    }
                    // field(DegreeName2; Rec.DegreeName2)
                    // {
                    // }//TODO
                    field("Work Experience (Years)"; Rec."Work Experience (Years)")
                    {
                    }
                    field("Mode of Study"; Rec."Mode of Study")
                    {
                        Caption = 'Mode of Study(*)';
                    }
                    field("User Name"; Rec."User Name")
                    {
                    }
                    field(Email; Rec.Email)
                    {
                    }
                    field("Application Fee Excepted"; Rec."Application Fee Excepted")
                    {
                    }
                    field(Confirmed; Rec.Confirmed)
                    {
                    }
                }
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
                        IF (Rec.Examination = Rec.Examination::KCSE) OR (Rec.Examination = Rec.Examination::KCE) OR (Rec.Examination = Rec.Examination::EACE) THEN BEGIN
                            "Principal PassesVisible" := FALSE;
                            "Subsidiary PassesVisible" := FALSE;
                            "Mean Grade AcquiredVisible" := TRUE;
                            "Points AcquiredVisible" := TRUE;
                        END
                        ELSE BEGIN
                            "Principal PassesVisible" := TRUE;
                            "Subsidiary PassesVisible" := TRUE;
                            "Mean Grade AcquiredVisible" := FALSE;
                            "Points AcquiredVisible" := FALSE;
                        END;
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
                part(ApptAc; "Application Form Academic")
                {
                    SubPageLink = "Application No." = FIELD("Application No.");
                }
            }
            part(ApptQl; "Application Form Qualification")
            {
                SubPageLink = "Application No." = FIELD("Application No.");
            }
            part(ApptEmp; "Application Form Employment")
            {
                SubPageLink = "Application No." = FIELD("Application No.");
            }
            part(Charges; "Application Receipt Lines")
            {
                Caption = 'Charges';
                SubPageLink = Application = FIELD("Application No.");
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
                    RunObject = Page "Application Form Academic Ref1";
                    //TODO RunPageLink = Field2 = FIELD("Application No.");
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
                        //ApprovalEntries.Setfilters(DATABASE::39005841, DocumentType, Rec."Application No.");
                        // ApprovalEntries.RUN;
                    end;
                }
                action(sendApproval)
                {
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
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

                        /*Send the current record to the department approval stage*/
                        Rec.TESTFIELD(Surname);
                        Rec.TESTFIELD("First Choice Course");
                        Rec.TESTFIELD(Campus);
                        Rec.TESTFIELD("Mode of Study");
                        //TESTFIELD("Address for Correspondence1");
                        Rec.TESTFIELD("Telephone No. 1");
                        Rec.TESTFIELD("Payments By");
                        Rec.TESTFIELD("ID Number");
                        Rec.TESTFIELD(Cohort);
                        REC.TESTFIELD("Mean Grade Acquired");

                        IF (rEC.Gender = Rec.Gender::" ") THEN BEGIN
                            ERROR('Select Gender');
                        END;

                        IF CONFIRM('Send Application For Approval?', TRUE) = FALSE THEN BEGIN EXIT END;

                        IF Prog.GET(Rec."First Choice Course") THEN
                            IF Prog."Exempt Application Fee" = TRUE THEN BEGIN
                                TransferToAdmission();
                                Rec."Application Fee Excepted" := TRUE;
                                Rec.Status := Rec.Status::"Provisional Admission";
                                Rec."Registered By" := USERID;
                            END ELSE BEGIN
                                Rec.Status := Rec.Status::Department;
                                Rec."Registered By" := USERID;
                            END;
                        Rec."User ID" := USERID;
                        Rec.MODIFY;
                        MESSAGE('The Application has been sent to the Next Approval Level');

                    end;
                }
                action(cancellsApproval)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;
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
                        DocType := DocType::"Student Applications";
                        showmessage := TRUE;
                        ManualCancel := TRUE;
                        CLEAR(tableNo);
                        //tableNo := DATABASE::Table39005841;
                        //IF ApprovalMgt.CancelApproval(tableNo,DocType,"Application No.",showmessage,ManualCancel) THEN;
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
                        AppRec.SETFILTER(AppRec."Application No.", Rec."Application No.");
                        REPORT.RUN(39106734, TRUE, TRUE, AppRec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;
    end;

    trigger OnInit()
    begin
        "Points AcquiredVisible" := TRUE;
        "Mean Grade AcquiredVisible" := TRUE;
        "Subsidiary PassesVisible" := TRUE;
        "Principal PassesVisible" := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Settlement Type" := 'REGULAR';
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        OnAfterGetCurrRecord;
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
        
        "Principal PassesVisible": Boolean;
        
        "Subsidiary PassesVisible": Boolean;
        
        "Mean Grade AcquiredVisible": Boolean;
        
        "Points AcquiredVisible": Boolean;
        Text19076066: Label 'Personal Details';
        Text19060472: Label 'Degree Choices';
        Text19037194: Label 'Academic Background';
        UserMgt: Codeunit "User Setup Management BR";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,Admission;
        // ApprovalEntries: Page "Approval Entries";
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
        /*Programme.RESET;
        IF Programme.GET(DegreeCode) THEN
          BEGIN
            DegreeName:=Programme."Bank Account No";
          END
        ELSE
          BEGIN*/
        DegreeName := '';
        //END;

    end;

    procedure GetFaculty(var DegreeCode: Code[20]) FacultyName: Text[200]
    var
        DimVal: Record "Dimension Value";
    begin
        /*The function gets and returns the faculty name to the calling client*/
        FacultyName := '';
        /*Programme.RESET;
        IF Programme.GET(DegreeCode) THEN
          BEGIN
            DimVal.RESET;
            DimVal.SETRANGE(DimVal."Dimension Code",'COURSE');
            //DimVal.SETRANGE(DimVal.Code,Programme."School Code");
            IF DimVal.FIND('-') THEN
              BEGIN
                FacultyName:=DimVal.Name;
              END;
          END;*/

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
        //FormerSchool.RESET;
        FormerSchoolName := '';
        /*IF FormerSchool.GET(FormerSchoolCode) THEN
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

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        Age := GetAge(Rec."Date Of Birth");
        NationalityName := GetCountry(Rec.Nationality);
        CountryOfOriginName := GetCountry(Rec."Country of Origin");
        //DegreeName1:=GetDegree("First Degree Choice");
        //DegreeName2:=GetDegree("Second Degree Choice");
        //FacultyName1:=GetFaculty("First Degree Choice");
        //FacultyName2:=GetFaculty("Second Degree Choice");
        FormerSchoolName := getFormerSchool(Rec."Former School Code");
        IF (Rec.Examination = Rec.Examination::KCSE) OR (Rec.Examination = Rec.Examination::KCE) OR (Rec.Examination = Rec.Examination::EACE) THEN BEGIN
            "Principal PassesVisible" := FALSE;
            "Subsidiary PassesVisible" := FALSE;
            "Mean Grade AcquiredVisible" := TRUE;
            "Points AcquiredVisible" := TRUE;
        END
        ELSE BEGIN
            "Principal PassesVisible" := TRUE;
            "Subsidiary PassesVisible" := TRUE;
            "Mean Grade AcquiredVisible" := FALSE;
            "Points AcquiredVisible" := FALSE;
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
        //IF Rec.GET(Applicant) THEN BEGIN
        AdminSetup.RESET;
        AdminSetup.SETRANGE(AdminSetup.Degree, Rec."Admitted Course");
        AdminSetup.SETRANGE(AdminSetup.Campus, Rec.Campus);
        /*Get the RECord and transfer the details to the admissions database*/

        WITH Admissions DO BEGIN
            /*Transfer the details into the admission database table*/
            INIT;
            "Admission No." := Rec."Application No.";
            //VALIDATE("Admission No.");
            Date := TODAY;
            "Application No." := Rec."Application No.";
            // "Admission Type":="Admission Type"::Direct;
            "Academic Year" := Rec."Academic Year";
            Surname := Rec.Surname;
            "Other Names" := Rec."Other Names";
            "Degree Admitted To" := Rec."Admitted Course";
            VALIDATE("Degree Admitted To");
            "Date Of Birth" := Rec."Date Of Birth";
            Gender := Rec.Gender;
            "Marital Status" := Rec."Marital Status";
            Nationality := Rec.Nationality;
            "Correspondence Address 1" := Rec."Address for Correspondence1";
            "Correspondence Address 2" := Rec."Address for Correspondence2";
            "Correspondence Address 3" := Rec."Address for Correspondence3";
            "Telephone No. 1" := Rec."Telephone No. 1";
            "Telephone No. 2" := Rec."Telephone No. 2";
            "Former School Code" := Rec."Former School Code";
            "Index Number" := Rec."Index Number";
            "Stage Admitted To" := Rec."Admitted To Stage";
            "Semester Admitted To" := Rec."Admitted Semester";
            "Settlement Type" := Rec."Settlement Type";
            Title := Rec.Title;
            "Student Posting Group" := 'STUDent';

            INSERT();
            Rec."Admission No" := Admissions."Admission No.";
            Rec."Batch No." := 'SPS-' + Cohorts;
        END;
        /*Get the subject details and transfer the  same to the admissions subject*/
        ApplicationSubject.RESET;
        ApplicationSubject.SETRANGE(ApplicationSubject."Application No.", Rec."Application No.");
        IF ApplicationSubject.FIND('-') THEN BEGIN
            /*Get the last number in the admissions table*/
            AdmissionSubject.RESET;
            IF AdmissionSubject.FIND('+') THEN BEGIN
                LineNo := AdmissionSubject."Line No.";
            END
            ELSE BEGIN
                LineNo := 0;
            END;

            /*Insert the new RECords into the database table*/
            REPEAT
                WITH AdmissionSubject DO BEGIN
                    INIT;
                    "Line No." := LineNo + 1;
                    "Admission No." := NewAdminCode;
                    "Subject Code" := ApplicationSubject."Subject Code";
                    Grade := Grade;
                    INSERT();
                    LineNo := LineNo + 1;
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
        //END;
        /*Check if the user is to print*/
        IF PrintAdmission = TRUE THEN BEGIN
            REPORT.RUN(52404, TRUE, TRUE, Admissions)
        END;

    end;
}

