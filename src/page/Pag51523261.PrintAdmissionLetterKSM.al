page 51523261 "Print Admission Letter-KSM"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admission Form Header";
    SourceTableView = WHERE(Status = CONST(New),
                             "Admission No." = FILTER(<> 0),
                             Status = FILTER(<> Filled),
                             Campus = CONST('KSM'));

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
                field("Admission No."; Rec."Admission No.")
                {
                }
                field("Application No."; Rec."Application No.")
                {
                    Editable = false;
                }
                field("Continuing Student"; Rec."Continuing Student")
                {
                }
                field("Contuing Student No"; Rec."Contuing Student No")
                {
                }
                field(Date; Rec.Date)
                {
                    Editable = false;
                }
                field("Degree Admitted To"; Rec."Degree Admitted To")
                {
                    Editable = false;
                }
                field("Stage Admitted To"; Rec."Stage Admitted To")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                    Editable = false;
                }
                field("Settlement Type"; Rec."Settlement Type")
                {
                }
                field("Semester Admitted To"; Rec."Semester Admitted To")
                {
                }
                field(Surname; Rec.Surname)
                {
                    Editable = false;
                }
                field("Other Names"; Rec."Other Names")
                {
                    Editable = false;
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    Editable = false;
                }
                field(Gender; Rec.Gender)
                {
                    Editable = false;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Editable = false;
                }
                field(Nationality; Rec.Nationality)
                {
                    Editable = false;
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Student Posting Group"; Rec."Student Posting Group")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Admit Student")
                {
                    Caption = 'Admit Student';
                    Image = PostingEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        /*Ask for confirmation  about the filling in*/
                        IF CONFIRM('Do you Want to Admit Selected Students?', TRUE) = FALSE THEN BEGIN EXIT END;

                        /*Mark the record as filled*/
                        TakeStudentToRegistration();

                    end;
                }
                action("&Print Admission Letter & Fee Structure")
                {
                    Caption = '&Print Admission Letter & Fee Structure';
                    Image = Print;
                    Promoted = true;

                    trigger OnAction()
                    begin

                        /*Ask for the user confirmation*/
                        IF CONFIRM('Print out Admissions Letters and Fee Structure for Selected Admissions?', TRUE) = FALSE THEN BEGIN EXIT END;
                        Admissions.RESET;
                        Admissions.SETRANGE(Admissions."Admission Type", Admissions."Admission Type"::Direct);
                        Admissions.SETRANGE(Admissions.Select, TRUE);
                        Admissions.SETRANGE(Admissions.Status, Admissions.Status::New);

                        REPORT.RUN(51523090, TRUE, TRUE, Admissions)

                    end;
                }
                action("Admission Card")
                {
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    // RunObject = Page 39005962;
                    //TODO RunPageLink = Field6 = FIELD("Application No.");
                }
                action("Return to Committee")
                {
                    Caption = 'Return to Committee';

                    trigger OnAction()
                    begin

                        IF AppRec.GET(Rec."Admission No.") THEN BEGIN
                            AppRec.Status := AppRec.Status::"Department Approved";
                            AppRec.MODIFY;
                            MESSAGE('Applicant Retuned to Comitte Stage')
                        END;
                    end;
                }
                action("Select All")
                {
                    Image = SelectField;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Apps.RESET;
                        Apps.SETRANGE(Apps.Status, Apps.Status::New);
                        IF Apps.FIND('-') THEN BEGIN
                            REPEAT
                                Apps.Select := TRUE;
                                Apps.MODIFY;
                            UNTIL
                            Apps.NEXT = 0;
                        END;
                    end;
                }
                action("Un-Select All")
                {
                    Image = SelectEntries;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Apps.RESET;
                        Apps.SETRANGE(Apps.Status, Apps.Status::New);
                        IF Apps.FIND('-') THEN BEGIN
                            REPEAT
                                Apps.Select := FALSE;
                                Apps.MODIFY;
                            UNTIL
                            Apps.NEXT = 0;
                        END;
                    end;
                }
                // separator()
                // {
                // }
                action("Show All")
                {
                    Image = ClearFilter;

                    trigger OnAction()
                    begin
                        //setfilter(Apps.Status,0);
                        Rec.RESET;
                        Rec.SETRANGE(Status, Rec.Status::New);
                    end;
                }
                action("Show UnSelected Only")
                {
                    Image = "Filter";

                    trigger OnAction()
                    begin
                        Rec.RESET;
                        Rec.SETRANGE(Status, Rec.Status::New);
                        Rec.SETFILTER(Select, '%1', TRUE);
                    end;
                }
            }
            action("Mark As Verified")
            {
                Image = Confirm;
                Promoted = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Do you really want to Verify the document?') THEN BEGIN
                        REC.TESTFIELD(Campus);
                        //TESTFIELD("Intake Code");
                        //Status:=Status::Filled;
                        //"Documents Verified":=TRUE;
                        //"Documents Verified By":=USERID;
                        Rec.MODIFY;
                    END;
                end;
            }
        }
    }

    var
        Apps: Record "Admission Form Header";
        SendToPrinter: Boolean;
        progs: Record Programme;
        Admissions: Record "Admission Form Header";
        PrintToPrinter: Boolean;
        ReportAdm: Record "Admission Form Header";
        FacultyName: Text[30];
        DegreeName: Text[200];
        AgeText: Text[100];
        NationalityName: Text[30];
        ReligionName: Text[30];
        FormerSchoolName: Text[30];
        HasValue: Boolean;
        Cust: Record Customer;
        CourseRegistration: Record "Course Registration";
        AppRec: Record "Application Form Header";
        AdminSetup: Record "Admissions Number Setup";
        NewAdminCode: Code[100];
        NoSeriesMgt: Codeunit "No. Series";
        IDExist: Boolean;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        "*********************Helb": Integer;
        Progr: Code[10];
        Studa: Code[10];
        Studb: Code[20];
        Helb: Code[10];
        CourseRegFaculty: Code[10];
        CourseRegProg: Code[10];
        SendAdmissionLetterRpt: Report "Send Admission Letter";
        AdmissionFormHeaderRec: Record "Admission Form Header";
        GenSetup: Record "General Set-Up";

    procedure GetCountry(var CountryCode: Code[20]; var CountryName: Text[30])
    var
        Country: Record 9;
    begin
        /*Get the country name and display the result*/
        Country.RESET;
        CountryName := '';
        IF Country.GET(CountryCode) THEN BEGIN
            CountryName := Country.Name;
        END;

    end;

    procedure GetSchoolName(var SchoolCode: Code[20]; var SchoolName: Text[30])
    begin
        /*Get the former school name and display the results
        FormerSchool.RESET;
        SchoolName:='';
        IF FormerSchool.GET(SchoolCode) THEN
          BEGIN
            SchoolName:=FormerSchool.Description;
          END;
          */

    end;

    procedure GetDegreeName(var DegreeCode: Code[20]; var DegreeName: Text[200])
    var
        Programme: Record Programme;
    begin
        /*get the degree name and display the results*/
        Programme.RESET;
        DegreeName := '';
        IF Programme.GET(DegreeCode) THEN BEGIN
            DegreeName := Programme.Description;
        END;

    end;

    procedure GetFacultyName(var DegreeCode: Code[20]; var FacultyName: Text[30])
    var
        Programme: Record Programme;
        DimVal: Record "Dimension Value";
    begin
        /*Get the faculty name and return the result
        Programme.RESET;
        FacultyName:='';
        
        IF Programme.GET(DegreeCode) THEN
          BEGIN
            DimVal.RESET;
            DimVal.SETRANGE(DimVal."Dimension Code",'FACULTY');
            DimVal.SETRANGE(DimVal.Code,Programme."Min No. of Courses");
            IF DimVal.FIND('-') THEN
              BEGIN
                FacultyName:=DimVal.Name;
              END;
          END;
         */

    end;

    procedure GetAge(var StartDate: Date; var AgeText: Text[100])
    var
        HRDates: Codeunit "HR Dates";
    begin
        /*Get the age based on the dates inserted*/
        IF StartDate = 0D THEN BEGIN StartDate := TODAY END;

        AgeText := HRDates.DetermineAge(StartDate, TODAY);

    end;

    procedure GetReligionName(var ReligionCode: Code[20]; var ReligionName: Text[30])
    begin
        /*Get the religion name and display the result
        Religion.RESET;
        ReligionName:='';
        IF Religion.GET(ReligionCode) THEN
          BEGIN
            ReligionName:=Religion.Description;
          END;
          */

    end;

    procedure TakeStudentToRegistration()
    var
        AdmissionLetterRpt: Report "Admission Letter";
        AdmissionFormHeaderRec: Record "Admission Form Header";
        //TODO  SMTP: Record 409;
        FileName: Text;
        Body: Text;
        FilePath: Text;
        Subject: Text;
        //todo  SMTPMail: Codeunit "400";
        FirstCharaters: Text;
        SecondCharaters: Text;
        EmailAddress: Text;
    begin
        /*Admissions.RESET;
        Admissions.SETRANGE(Admissions.Status,Admissions.Status::New);
        Admissions.SETRANGE(Admissions.Select,TRUE);
        Admissions.SETRANGE(Admissions."Continuing Student",FALSE);
        Admissions.SETFILTER(Admissions.Campus,'<>%1','KSM');*/

        CurrPage.SETSELECTIONFILTER(Admissions);
        Admissions.SETRANGE(Admissions."Continuing Student", FALSE);
        IF Admissions.FIND('-') THEN BEGIN
            REPEAT
                Admissions.TESTFIELD(Admissions.Gender);
                IF AppRec.GET(Admissions."Application No.") THEN BEGIN

                    IF (Admissions.Campus = '') AND (AppRec.Campus <> '') THEN //JKN CBSL 10th Sep 2021
                        Admissions.Campus := AppRec.Campus;

                    Cust.RESET;
                    //TODO Cust.SETRANGE(Cust."ID No", AppRec."ID Number");
                    IF Cust.FIND('-') AND (AppRec."ID Number" <> '') THEN BEGIN
                        IDExist := TRUE;
                        ERROR('ID Number No. ' + AppRec."ID Number" + ' Already Exist For Student No.' + Cust."No.");
                    END;
                END;
                //Admissions.CALCFIELDS(Admissions.Campus);
                AdminSetup.SETRANGE(AdminSetup.Campus, Admissions.Campus);
                IF AdminSetup.FIND('-') THEN BEGIN
                    NewAdminCode := NoSeriesMgt.GetNextNo(AdminSetup."No. Series", 0D, TRUE);
                    //NewAdminCode:=AdminSetup.Prefix + '-' +NewAdminCode+ '-' + AdminSetup.Year;
                    NewAdminCode := AdminSetup.Prefix + NewAdminCode;
                END
                ELSE BEGIN
                    ERROR('The Admission Number Setup For Campus ' + FORMAT(Admissions.Campus) + ' Does Not Exist');
                END;

                Cust.INIT;
                Cust."No." := NewAdminCode;
                Cust.Name := COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names", 1, 30);
                Cust."Search Name" := UPPERCASE(COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names", 1, 30));
                Cust.Address := Admissions."Correspondence Address 1";
                Cust."Address 2" := COPYSTR(Admissions."Correspondence Address 2" + ',' + Admissions."Correspondence Address 3", 1, 30);
                Cust."Phone No." := Admissions."Telephone No. 1" + ',' + Admissions."Telephone No. 2";
                Cust."Telex No." := Admissions."Fax No.";
                Cust."E-Mail" := Admissions."E-Mail";
                //TODO  Cust.Gender := Admissions.Gender;
                Cust."Date Of Birth" := Admissions."Date Of Birth";
                Cust."Date Registered" := TODAY;
                Cust."Customer Type" := Cust."Customer Type"::Student;
                //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                IF AppRec.GET(Admissions."Admission No.") THEN BEGIN
                    //TODO  Cust."ID No" := AppRec."ID Number";
                    Cust."Global Dimension 1 Code" := AppRec.Campus;
                    Cust."Payments By" := AppRec."Payments By";
                    //TODO  Cust."Intake Period" := AppRec.Cohort;


                    FirstCharaters := COPYSTR(NewAdminCode, 1, 2);
                    SecondCharaters := COPYSTR(NewAdminCode, 4);
                    EmailAddress := FirstCharaters + SecondCharaters;

                    Cust."KCA Email" := EmailAddress + '@students.kca.ac.ke'; //JKN === Verify

                END;
                Cust."KCAU No" := NewAdminCode;
                Cust."Marital Status" := Admissions."Marital Status";
                Cust.Citizenship := FORMAT(REC.Nationality);
                //TODO Cust.Religion := FORMAT(Religion);
                Cust."Application Method" := Cust."Application Method"::"Apply to Oldest";
                Cust."Customer Posting Group" := Rec."Student Posting Group";
                Cust."Name 2" := AppRec.Surname;
                //TODO Cust."Name 3" := AppRec."Other Names";
                Cust."Phone No." := Rec."Telephone No. 1";
                Cust."Telex No." := Rec."Telephone No. 2";
                Cust."E-Mail" := Rec."E-Mail";
                Cust.VALIDATE(Cust."Customer Posting Group");
                Cust.County := AppRec."County Code";
                //TODO  Cust."Government Sponsered?" := Rec."Government Sponsered?";
                Cust.INSERT();
                //Replicator
                //  TableNo:=18;
                //  Custom_Log.Insert_Rec(TableNo,'No.='+NewAdminCode,'INS');


                //insert the course registration details
                CourseRegistration.RESET;
                CourseRegistration.INIT;
                CourseRegistration."Reg. Transacton ID" := '';
                CourseRegistration.VALIDATE(CourseRegistration."Reg. Transacton ID");
                CourseRegistration."Student No." := NewAdminCode;
                CourseRegistration.Programme := Admissions."Degree Admitted To";
                CourseRegistration.Semester := Admissions."Semester Admitted To";
                //  CourseRegistration.Stage:=Admissions."Degree Admitted To";

                CourseRegistration."Student Type" := CourseRegistration."Student Type"::" ";
                CourseRegistration."Registration Date" := TODAY;
                //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                CourseRegistration.VALIDATE(CourseRegistration.Programme);
                IF AppRec.GET(Admissions."Admission No.") THEN BEGIN
                    CourseRegistration."Intake Code" := AppRec.Cohort;
                END;
                CourseRegistration."User ID" := USERID;

                CourseRegistration.INSERT;

                //Replicator
                TableNo := 39106364;
                //   Custom_Log.Insert_Rec(TableNo,'"Reg. Transacton ID"='+CourseRegistration."Reg. Transacton ID"+
                //   ',"Student No."='+NewAdminCode+',Programme='+Admissions."Degree Admitted To",'INS');


                CourseRegistration.RESET;
                CourseRegistration.SETRANGE(CourseRegistration."Student No.", Rec."Admission No.");
                IF CourseRegistration.FIND('+') THEN BEGIN
                    CourseRegistration."Registration Date" := TODAY;
                    CourseRegistration.VALIDATE(CourseRegistration."Registration Date");
                    //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                    //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                    CourseRegistration.MODIFY;

                END;



                //insert the details related to the next of kin of the student into the database
                /*AdminKin.RESET;
                AdminKin.SETRANGE(AdminKin."Admission No.","Admission No.");
                IF AdminKin.FIND('-') THEN
                    BEGIN
                        REPEAT
                            StudentKin.RESET;
                            StudentKin.INIT;
                                StudentKin."Student No":=NewAdminCode;
                                StudentKin.Relationship:=AdminKin.Relationship;
                                StudentKin.SurName:=AdminKin."Full Name";
                                //StudentKin."Other Names":=EnrollmentNextofKin."Other Names";
                                //StudentKin."ID No/Passport No":=EnrollmentNextofKin."ID No/Passport No";
                                //StudentKin."Date Of Birth":=EnrollmentNextofKin."Date Of Birth";
                                //StudentKin.Occupation:=EnrollmentNextofKin.Occupation;
                                StudentKin."Office Tel No":=AdminKin."Telephone No. 1";
                                StudentKin."Home Tel No":=AdminKin."Telephone No. 2";
                                //StudentKin.Remarks:=EnrollmentNextofKin.Remarks;
                            StudentKin.INSERT;
                        UNTIL AdminKin.NEXT=0;
                    END;

            //insert the details in relation to the guardian/sponsor into the database in relation to the current student
            IF "Mother Alive Or Dead"="Mother Alive Or Dead"::Alive THEN
                    BEGIN
                     IF "Mother Full Name"<>'' THEN BEGIN
                      StudentGuardian.RESET;
                      StudentGuardian.INIT;
                      StudentGuardian."Student No.":=NewAdminCode;
                      StudentGuardian.Names:="Mother Full Name";
                      StudentGuardian.INSERT;
                      END;
                    END;
            IF "Father Alive Or Dead"="Father Alive Or Dead"::Alive THEN
                    BEGIN
                    IF "Father Full Name"<>'' THEN BEGIN
                      StudentGuardian.RESET;
                      StudentGuardian.INIT;
                      StudentGuardian."Student No.":=NewAdminCode;
                      StudentGuardian.Names:=Admissions."Father Full Name";
                      StudentGuardian.INSERT;
                      END;
                    END;
            IF "Guardian Full Name"<>'' THEN
                    BEGIN
                    IF "Guardian Full Name"<>'' THEN BEGIN
                      StudentGuardian.RESET;
                      StudentGuardian.INIT;
                      StudentGuardian."Student No.":=NewAdminCode;
                      StudentGuardian.Names:=Admissions."Guardian Full Name";
                      StudentGuardian.INSERT;
                      END;
                    END;*/
                IF IDExist = FALSE THEN BEGIN
                    Admissions.Status := Admissions.Status::Filled;
                    Admissions."Registration No" := NewAdminCode;
                    Admissions.MODIFY;
                END;
            UNTIL Admissions.NEXT = 0;


            /*

                    //insert the details in relation to the student history as detailed in the application
                        EnrollmentEducationHistory.RESET;
                        EnrollmentEducationHistory.SETRANGE(EnrollmentEducationHistory."Enquiry No.",Enrollment."Enquiry No.");
                        IF EnrollmentEducationHistory.FIND('-') THEN
                            BEGIN
                                REPEAT
                                    EducationHistory.RESET;
                                    EducationHistory.INIT;
                                        EducationHistory."Student No.":=Rec."No.";
                                        EducationHistory.From:=EnrollmentEducationHistory.From;
                                        EducationHistory."To":=EnrollmentEducationHistory."To";
                                        EducationHistory.Qualifications:=EnrollmentEducationHistory.Qualifications;
                                        EducationHistory.Instituition:=EnrollmentEducationHistory.Instituition;
                                        EducationHistory.Remarks:=EnrollmentEducationHistory.Remarks;
                                        EducationHistory."Aggregate Result/Award":=EnrollmentEducationHistory."Aggregate Result/Award";
                                    EducationHistory.INSERT;
                                UNTIL EnrollmentEducationHistory.NEXT=0;
                            END;
                    //update the status of the application
                        Enrollment."Registration No":=Rec."No.";
                        Enrollment.Status:=Enrollment.Status::Admitted;
                        Enrollment.MODIFY;

             */
        END;

        // Contuing Students
        /*Admissions.RESET;
        Admissions.SETRANGE(Admissions.Status,Admissions.Status::New);
        Admissions.SETRANGE(Admissions.Select,TRUE);
        Admissions.SETRANGE(Admissions."Continuing Student",TRUE);*/
        CurrPage.SETSELECTIONFILTER(Admissions);
        Admissions.SETRANGE(Admissions."Continuing Student", TRUE);
        IF Admissions.FIND('-') THEN BEGIN
            REPEAT
            BEGIN
                Admissions.TESTFIELD(Admissions."Contuing Student No");
                IF Cust.GET(Admissions."Contuing Student No") THEN BEGIN
                    NewAdminCode := Cust."No.";
                    //Cust.Name:=COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names",1,30);
                    Cust."Search Name" := UPPERCASE(COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names", 1, 30));
                    Cust.Address := Admissions."Correspondence Address 1";
                    Cust."Address 2" := COPYSTR(Admissions."Correspondence Address 2" + ',' + Admissions."Correspondence Address 3", 1, 30);
                    Cust."Phone No." := Admissions."Telephone No. 1" + ',' + Admissions."Telephone No. 2";
                    Cust."Telex No." := Admissions."Fax No.";
                    Cust."E-Mail" := Admissions."E-Mail";
                    //TODO  Cust.Gender := Admissions.Gender;
                    Cust."Date Of Birth" := Admissions."Date Of Birth";
                    // Cust."Date Registered":=TODAY;
                    Cust."Customer Type" := Cust."Customer Type"::Student;
                    //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                    IF AppRec.GET(Rec."Application No.") THEN BEGIN
                        //todo  Cust."ID No" := AppRec."ID Number";
                        Cust."Global Dimension 1 Code" := AppRec.Campus;
                        Cust."Payments By" := AppRec."Payments By";
                    END;
                    // Cust."KCAU No" :=NewAdminCode;
                    Cust."Marital Status" := Admissions."Marital Status";
                    Cust.Citizenship := FORMAT(Rec.Nationality);
                    //TODO Cust.Religion := FORMAT(Rec.Religion);
                    Cust."Application Method" := Cust."Application Method"::"Apply to Oldest";
                    Cust."Customer Posting Group" := Rec."Student Posting Group";
                    Cust.VALIDATE(Cust."Customer Posting Group");
                    Cust.MODIFY;

                    TableNo := 18;
                    //TODO Custom_Log.Insert_Rec(TableNo, 'No.=' + Cust."No.", 'MOD');


                    //insert the course registration details
                    CourseRegistration.RESET;
                    CourseRegistration.INIT;
                    CourseRegistration."Reg. Transacton ID" := '';
                    CourseRegistration.VALIDATE(CourseRegistration."Reg. Transacton ID");
                    CourseRegistration."Student No." := NewAdminCode;
                    CourseRegistration.Programme := Admissions."Degree Admitted To";
                    CourseRegistration.Semester := Admissions."Semester Admitted To";
                    CourseRegistration.Stage := Admissions."Degree Admitted To";
                    CourseRegistration."Student Type" := CourseRegistration."Student Type"::" ";
                    CourseRegistration."Registration Date" := TODAY;
                    //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                    //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                    CourseRegistration.VALIDATE(CourseRegistration.Programme);
                    CourseRegistration."User ID" := USERID;
                    IF AppRec.GET(Admissions."Application No.") THEN
                        CourseRegistration."Intake Code" := AppRec.Cohort;

                    CourseRegistration.INSERT;
                    //Replicator
                    TableNo := 39106364;
                    //  Custom_Log.Insert_Rec(TableNo,'"Reg. Transacton ID"='+CourseRegistration."Reg. Transacton ID"+
                    //  ',"Student No."='+NewAdminCode+',Programme='+Admissions."Degree Admitted To",'MOD');


                    CourseRegistration.RESET;
                    CourseRegistration.SETRANGE(CourseRegistration."Student No.", Rec."Admission No.");
                    IF CourseRegistration.FIND('+') THEN BEGIN
                        CourseRegistration."Registration Date" := TODAY;
                        CourseRegistration.VALIDATE(CourseRegistration."Registration Date");
                        //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                        //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                        IF AppRec.GET(Admissions."Application No.") THEN
                            CourseRegistration."Intake Code" := AppRec.Cohort;

                        CourseRegistration.MODIFY;

                    END;



                    //insert the details related to the next of kin of the student into the database
                    /*AdminKin.RESET;
                    AdminKin.SETRANGE(AdminKin."Admission No.","Admission No.");
                    IF AdminKin.FIND('-') THEN
                        BEGIN
                            REPEAT
                                StudentKin.RESET;
                                StudentKin.INIT;
                                    StudentKin."Student No":=NewAdminCode;
                                    StudentKin.Relationship:=AdminKin.Relationship;
                                    StudentKin.SurName:=AdminKin."Full Name";
                                    //StudentKin."Other Names":=EnrollmentNextofKin."Other Names";
                                    //StudentKin."ID No/Passport No":=EnrollmentNextofKin."ID No/Passport No";
                                    //StudentKin."Date Of Birth":=EnrollmentNextofKin."Date Of Birth";
                                    //StudentKin.Occupation:=EnrollmentNextofKin.Occupation;
                                    StudentKin."Office Tel No":=AdminKin."Telephone No. 1";
                                    StudentKin."Home Tel No":=AdminKin."Telephone No. 2";
                                    //StudentKin.Remarks:=EnrollmentNextofKin.Remarks;
                                StudentKin.INSERT;
                            UNTIL AdminKin.NEXT=0;
                        END;
        
                //insert the details in relation to the guardian/sponsor into the database in relation to the current student
                IF "Mother Alive Or Dead"="Mother Alive Or Dead"::Alive THEN
                        BEGIN
                         IF "Mother Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:="Mother Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Father Alive Or Dead"="Father Alive Or Dead"::Alive THEN
                        BEGIN
                        IF "Father Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Father Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Guardian Full Name"<>'' THEN
                        BEGIN
                        IF "Guardian Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Guardian Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;*/
                END;

            END;
            Admissions.Status := Admissions.Status::Filled;
            Admissions."Registration No" := NewAdminCode;
            Admissions.MODIFY;

            UNTIL Admissions.NEXT = 0;


        END;


        //Send Letter
        GenSetup.GET;


        IF GenSetup."Auto Send Application Letter" THEN BEGIN
            GenSetup.TESTFIELD("File Path");

            AdmissionFormHeaderRec.RESET;
            AdmissionFormHeaderRec.SETRANGE("Admission No.", Rec."Admission No.");
            IF AdmissionFormHeaderRec.FINDFIRST THEN BEGIN

                /* Rec.TESTFIELD("E-Mail");
                FileName := Rec.Surname + '_Admission_Letter.pdf';
                FilePath := GenSetup."File Path" + FileName;
                AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
                IF FILE.EXISTS(FilePath) THEN
                    FILE.ERASE(FilePath);
                AdmissionLetterRpt.SAVEASPDF(FilePath);

                Subject := 'Admission Letter for -' + Rec.Surname + '' + REC."Other Names";
                SMTP.GET;
                //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                SMTPMail.CreateMessage('KCA', SMTP."User ID", rEC."E-Mail", Subject, '', TRUE);
                //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')

                SMTPMail.AppendBody('Dear' + ' ' + rec.Surname + ',');
                SMTPMail.AppendBody('<br><br>');
                Body := 'Herein, Please find  attached  admission letter';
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
                MESSAGE('Admission Letter successfully sent'); *///TODO
            END;
        END;

    end;
}

