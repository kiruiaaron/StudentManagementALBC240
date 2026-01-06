
page 51523102 "Application Form Header_View"
{
    DeleteAllowed = false;
    Editable = false;
    PageType = Document;
    SourceTable = "Application Form Header";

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
                    // }//todo
                    field(Gender; Rec.Gender)
                    {
                    }
                    field("Marital Status"; Rec."Marital Status")
                    {
                    }
                    field("Country of Origin"; Rec."Country of Origin")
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
                        Style = Unfavorable;
                        StyleExpr = TRUE;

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
                    field("Government Sponsered?"; Rec."Government Sponsered?")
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
                            IF recProgramme.GET(Rec."First Choice Course") THEN BEGIN
                                DegreeName1 := recProgramme.Description;
                                Rec.Faculty1 := recProgramme.Department;
                                FacultyName1 := GetFaculty(Rec."First Choice Course");
                            END;

                        end;
                    }
                    // field(DegreeName1; Rec.DegreeName1)
                    // {
                    //     Editable = false;
                    // }//todo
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
                    // }//todo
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
                        GetCurrRecord;
                    end;
                }
                field("A Level"; Rec."A Level")
                {
                }
                field("Mean Grade Acquired"; Rec."Mean Grade Acquired")
                {
                    Caption = 'Mean Grade Acquired(*)';
                    Style = AttentionAccent;
                    StyleExpr = TRUE;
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
                part(ApptAcc; "Application Form Academic")
                {
                    SubPageLink = "Application No." = FIELD("Application No.");
                }
            }
            part("Professional & Other Qualification"; "Application Form Qualification")
            {
                Caption = 'Professional & Other Qualification';
                SubPageLink = "Application No." = FIELD("Application No.");
            }
            // part("Employment History"; "Application Form Employment")
            // {
            //     Caption = 'Employment History';
            //     SubPageLink = "Application No." = FIELD("Application No.");
            // }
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
                    RunObject = Page "Application Form Academic";
                    RunPageLink = "Application No." = FIELD("Application No.");
                }
            }
        }
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Print Application Form")
                {
                    Image = ApplicationWorksheet;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        AppRec.SETFILTER(AppRec."Application No.", Rec."Application No.");
                        // REPORT.RUN(REPORT::Report67340, TRUE, TRUE, AppRec);//todo
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        GetCurrRecord;
    end;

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
        Text19076066: Label 'Personal Details';
        Text19060472: Label 'Degree Choices';
        Text19037194: Label 'Academic Background';
        UserMgt: Codeunit "User Setup Management BR";
        Doc_Type: Option LPO,Requisition,Imprest,"Payment Voucher";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,Admission;
        ApprovalEntries: Page "Approval Entries";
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

    procedure GetAcademicYear()
    begin
        IF AppSetup.GET() THEN BEGIN
            Rec."Academic Year" := AppSetup."Current Academic Year"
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
            Rec."Country of Origin" := Rec."Country of Origin";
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
          END;
          */
        //END;
        /*Check if the user is to print*/
        IF PrintAdmission = TRUE THEN BEGIN
            REPORT.RUN(52404, TRUE, TRUE, Admissions)
        END;

    end;

    local procedure GetCurrRecord()
    begin
        xRec := Rec;
        Age := GetAge(Rec."Date Of Birth");
        NationalityName := GetCountry(Rec.Nationality);
        CountryOfOriginName := GetCountry(Rec."Country of Origin");
        DegreeName1 := GetDegree(Rec."First Choice Course");
        DegreeName2 := GetDegree(Rec."Second Choice Course");
        FacultyName1 := GetFaculty(Rec."First Choice Course");
        FacultyName2 := GetFaculty(Rec."Second Choice Course");
        IF (Rec.Examination = REc.Examination::KCSE) OR (REC.Examination = Rec.Examination::KCE) OR (Rec.Examination = Rec.Examination::EACE) THEN BEGIN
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
}

