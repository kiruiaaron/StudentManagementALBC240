

page 51523016 "Admission Form Header Direct"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Document;
    SourceTable = "Admission Form Header";

    layout
    {
        area(content)
        {
            group("Student Personal Details")
            {
                Caption = 'Student Personal Details';
                Editable = false;
                field("Admission Type"; Rec."Admission Type")
                {
                    Caption = 'Admission Type/No.';
                    Editable = true;
                }
                field("Admission No."; Rec."Admission No.")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("Settlement Type"; Rec."Settlement Type")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                // field("Degree Admitted To"; Rec."Degree Admitted To")
                // {
                //     Caption = 'Prog. Code';

                //     trigger OnValidate()
                //     begin
                //         GetDegreeName("Degree Admitted To", DegreeName);
                //     end;
                // } // TODO
                // field(DegreeName; Rec.DegreeName)
                // {
                //     Caption = 'Prog. Name';
                //     Editable = false;
                // }//TODO
                field(Cohorts; Rec.Cohorts)
                {
                }
                field("Stage Admitted To"; Rec."Stage Admitted To")
                {
                }
                // field("Date Of Birth"; Rec."Date Of Birth")
                // {

                //     trigger OnValidate()
                //     begin
                //         GetAge("Date Of Birth", AgeText);
                //     end;
                // }//TODO
                field("ID No"; Rec."ID No")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Semester Admitted To"; Rec."Semester Admitted To")
                {
                    Caption = 'Semester';
                }
                field(Campus; Rec.Campus)
                {
                }
                // field(Nationality; Rec.Nationality)
                // {

                //     trigger OnValidate()
                //     begin
                //         GetCountry(Nationality, NationalityName);
                //     end;
                // }//TODO
                field("Marital Status"; Rec."Marital Status")
                {
                }
                // field(NationalityName; Rec.NationalityName)
                // {
                //     Caption = 'Nationality Name';
                //     Editable = false;
                // }//TODO
                // field(Religion; Rec.Religion)
                // {

                //     trigger OnValidate()
                //     begin
                //         Rec.GetReligionName(Religion, ReligionName);
                //     end;
                // }//TODO
                // field(Photo; Rec.Photo)
                // {
                // }
                field("Spouse Name"; Rec."Spouse Name")
                {
                }
                field("Spouse Address 1"; Rec."Spouse Address 1")
                {
                }
                field("Spouse Address 2"; Rec."Spouse Address 2")
                {
                }
                field("Spouse Address 3"; Rec."Spouse Address 3")
                {
                }
                field(Tribe; Rec.Tribe)
                {
                }
                field("Former School Code"; Rec."Former School Code")
                {
                    Caption = 'Last School Code';
                }
                field("Index Number"; Rec."Index Number")
                {
                }
                field("Mean Grade"; Rec."Mean Grade")
                {
                }
                field("Mother Alive Or Dead"; Rec."Mother Alive Or Dead")
                {
                }
                field("Mother Full Name"; Rec."Mother Full Name")
                {
                }
                field("Father Alive Or Dead"; Rec."Father Alive Or Dead")
                {
                }
                field("Father Full Name"; Rec."Father Full Name")
                {
                }
                field("Correspondence Address 1"; Rec."Correspondence Address 1")
                {
                }
                field("Correspondence Address 2"; Rec."Correspondence Address 2")
                {
                }
                field("Correspondence Address 3"; Rec."Correspondence Address 3")
                {
                }
            }
            group("Guardian Information")
            {
                Caption = 'Guardian Information';
                field("Gurdian Name"; Rec."Gurdian Name")
                {
                }
                field("Gurdian Relationship"; Rec."Gurdian Relationship")
                {
                }
                field("Gurdian Contacts"; Rec."Gurdian Contacts")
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
                action("Next of Kin")
                {
                    Caption = 'Next of Kin';
                    Image = CustomerContact;
                    Promoted = true;
                    RunObject = Page "Admission Form Next Of Kin";
                    //todo RunPageLink = Field2 = FIELD("Admission No.");
                }
                action("Emergency Communication")
                {
                    Caption = 'Emergency Communication';
                    Image = ContactPerson;
                    Promoted = true;
                    RunObject = Page "Admission Form Emergency Com";
                    //TODO  RunPageLink = Field2 = FIELD("Admission No.");
                }
                action("Subjects Qualification")
                {
                    Caption = 'Subjects Qualification';
                    Image = QualificationOverview;
                    Promoted = true;
                    RunObject = Page "Admission Form Academic";
                    RunPageLink = "Admission No." = FIELD("Admission No.");
                }
                action("Physical Health")
                {
                    Image = SalesLineDisc;
                    Promoted = true;
                    RunObject = Page "Programme Semesters";
                    RunPageLink = "Programme Code" = FIELD("Admission No.");
                    Visible = false;
                }
                action("Medical Data")
                {
                    Image = ViewDetails;
                    Promoted = true;
                    // RunObject = Page 39005944;
                    // TODO RunPageLink = Field2 = FIELD("Admission No.");
                    Visible = false;
                }
                action("Medical Info. 2")
                {
                    Image = ViewDocumentLine;
                    // RunObject = Page 39005945;
                    // TODO RunPageLink = Field6 = FIELD("Admission No.");
                    Visible = false;
                }
                action("Insurance Details")
                {
                    Image = InsuranceRegisters;
                    // RunObject = Page 39005946;
                    //TODO RunPageLink = Field2 = FIELD("Admission No.");
                    Visible = false;
                }
            }
        }
        area(processing)
        {
            action("Mark as Admitted")
            {
                Caption = 'Mark as Admitted';
                Image = Confirm;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
            }
            action("Acceptance & Correspondance")
            {
                Image = Addresses;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "Application Setup District";
                //TODO RunPageLink = Code = FIELD("Admission No.");
                Visible = false;
            }
            action(Photo)
            {
                Image = Picture;
                Promoted = true;
                PromotedIsBig = true;
                //TODO RunObject = Page 52017740;
                //TODO RunPageLink = Field1 = FIELD("Admission No.");
            }
            action("Mark As Verified")
            {
                Image = Confirm;
                Promoted = true;
            }
            separator("")
            {
            }
            action("KCSE Results")
            {
                Image = ApplicationWorksheet;
                //RunObject = Page 52018865;
                //TODO RunPageLink = Field2 = FIELD("Index Number");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;
    end;

    trigger OnInit()
    begin

        /*"Other ReasonEnable" := TRUE;
        EmploymentEnable := TRUE;
        "Course Not PreferenceEnable" := TRUE;
        "Overseas ScholarshipEnable" := TRUE;
        "Health ProblemEnable" := TRUE;
        "Family ProblemEnable" := TRUE;
        "Spouse Address 3Enable" := TRUE;
        "Spouse Address 2Enable" := TRUE;
        "Spouse Address 1Enable" := TRUE;
        "Spouse NameEnable" := TRUE;
        "Guardian OccupationEnable" := TRUE;
        "Guardian Full NameEnable" := TRUE;
        */

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        OnAfterGetCurrRecord;
    end;

    var
        Text19058780: Label 'Acceptance of Offer/Non-Acceptance of Offer';
        Text19071252: Label 'Ever suffered or had symptoms of the following';
        Text19025049: Label 'Reasons for Non-Acceptance of Offer';
        Text19049741: Label 'Medical details not covered by above';
        Text19069419: Label 'Last School Attended and Address of School';
        Text19015920: Label 'Family member ever suffered from';
        Text19012476: Label 'Immunizations received';
        Text19059485: Label 'Declaration Form In The Presence Of Parent/Guardian';
        Text19079474: Label 'Part II (Completed by a medical practioner)';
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

    local procedure OnAfterGetCurrRecord()
    begin
        /*xRec := Rec;
        {Display the details from the database}
        GetFacultyName("Degree Admitted To",FacultyName);
        GetDegreeName("Degree Admitted To",DegreeName);
        GetCountry(Nationality,NationalityName);
        GetReligionName(Religion,ReligionName);
        GetAge("Date Of Birth",AgeText);
        
        {Check if the mother or the father is alive or dead}
        IF ("Mother Alive Or Dead"="Mother Alive Or Dead"::"1") AND ("Father Alive Or Dead"="Father Alive Or Dead"::"1") THEN
          BEGIN
            {Disable the guardian details}
            "Guardian Full NameEnable" :=NOT FALSE;
            "Guardian OccupationEnable" :=NOT FALSE;
          END
        ELSE IF ("Mother Alive Or Dead"="Mother Alive Or Dead"::"0") AND ("Father Alive Or Dead"="Father Alive Or Dead"::"0") THEN
          BEGIN
            {Disable the guardian details}
            "Guardian Full NameEnable" :=FALSE;
            "Guardian OccupationEnable" :=FALSE;
          END;
        
        {Check the mariatl status of the student}
        IF "Marital Status"="Marital Status"::"0" THEN
          BEGIN
            {Disable the spouse details}
            "Spouse NameEnable" :=FALSE;
            "Spouse Address 1Enable" :=FALSE;
            "Spouse Address 2Enable" :=FALSE;
            "Spouse Address 3Enable" :=FALSE;
          END
        ELSE
          BEGIN
            {Enable the spouse details}
            "Spouse NameEnable" :=TRUE;
            "Spouse Address 1Enable" :=TRUE;
            "Spouse Address 2Enable" :=TRUE;
            "Spouse Address 3Enable" :=TRUE;
          END;
          */

    end;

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
        /*Get the former school name and display the results*/
        /*FormerSchool.RESET;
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
    var
        Religion: Record Religion;
    begin
        /*Get the religion name and display the result*/
        /*Religion.RESET;
        ReligionName:='';
        IF Religion.GET(ReligionCode) THEN
          BEGIN
            ReligionName:=Religion.Description;
          END;
          */

    end;

    procedure TakeStudentToRegistration()
    begin

        Admissions.RESET;
        Admissions.SETRANGE(Admissions.Status, Admissions.Status::New);
        Admissions.SETRANGE(Admissions.Select, TRUE);
        Admissions.SETRANGE(Admissions."Continuing Student", FALSE);
        Admissions.SETFILTER(Admissions.Campus, '<>%1', 'KSM');
        IF Admissions.FIND('-') THEN BEGIN
            REPEAT
                Admissions.TESTFIELD(Admissions.Gender);
                IF AppRec.GET(Admissions."Application No.") THEN BEGIN
                    Cust.RESET;
                    //TODO Cust.SETRANGE(Cust."ID No", AppRec."ID Number");
                    IF Cust.FIND('-') AND (AppRec."ID Number" <> '') THEN BEGIN
                        IDExist := TRUE;
                        ERROR('ID Number No. ' + AppRec."ID Number" + ' Already Exist For Student No.' + Cust."No.");
                    END;
                END;
                Admissions.CALCFIELDS(Admissions.Campus);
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
                //TODO Cust.Gender := Admissions.Gender;
                Cust."Date Of Birth" := Admissions."Date Of Birth";
                Cust."Date Registered" := TODAY;
                Cust."Customer Type" := Cust."Customer Type"::Student;
                //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                IF AppRec.GET(Admissions."Admission No.") THEN BEGIN
                    //TODO Cust."ID No" := AppRec."ID Number";
                    Cust."Global Dimension 1 Code" := AppRec.Campus;
                    Cust."Payments By" := AppRec."Payments By";
                    //TODO Cust."Intake Period" := AppRec.Cohort;
                END;
                Cust."KCAU No" := NewAdminCode;
                Cust."Marital Status" := Admissions."Marital Status";
                Cust.Citizenship := FORMAT(Rec.Nationality);
                //TODO Cust.Religion := FORMAT(Rec.Religion);
                Cust."Application Method" := Cust."Application Method"::"Apply to Oldest";
                Cust."Customer Posting Group" := Rec."Student Posting Group";
                Cust."Name 2" := AppRec.Surname;
                //TODO Cust."Name 3" := AppRec."Other Names";
                Cust."Phone No." := Rec."Telephone No. 1";
                Cust."Telex No." := Rec."Telephone No. 2";
                Cust."E-Mail" := Rec."E-Mail";
                Cust.VALIDATE(Cust."Customer Posting Group");
                Cust.County := AppRec."County Code";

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
                TableNo := 50049;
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
        Admissions.RESET;
        Admissions.SETRANGE(Admissions.Status, Admissions.Status::New);
        Admissions.SETRANGE(Admissions.Select, TRUE);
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
                    //TODO Cust.Gender := Admissions.Gender;
                    Cust."Date Of Birth" := Admissions."Date Of Birth";
                    // Cust."Date Registered":=TODAY;
                    Cust."Customer Type" := Cust."Customer Type"::Student;
                    //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                    IF AppRec.GET(Rec."Application No.") THEN BEGIN
                        //TODO Cust."ID No" := AppRec."ID Number";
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
                    TableNo := 50049;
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

    end;
}

