
table 51523033 "Application Form Header"
{
    DrillDownPageID = "Application Form Header list";
    LookupPageID = "Application Form Header list";
    Permissions = TableData 21 = rm;

    fields
    {
        field(1; "Application No."; Code[20])
        {
            Description = 'Stores the number of the application form in the database';
        }
        field(2; Date; Date)
        {
            Description = 'Stores the date when the application was made in the database';
        }
        field(3; "Application Date"; Date)
        {
            Description = 'Stores the date when the application was issued to the student';
        }
        field(4; Surname; Text[30])
        {
            Description = 'Stores the surname of the applicant in the database';

            trigger OnValidate()
            var
                LastEntry: Integer;
                AppAttachment: Record "Application File Attachment";
                ReqAttachment: Record "Online App Req Attachment";

            begin
                AppAttachment.RESET;
                AppAttachment.SETCURRENTKEY("Entry No.");
                IF AppAttachment.FIND('+') THEN
                    LastEntry := AppAttachment."Entry No.";

                ReqAttachment.RESET;
                ReqAttachment.SETRANGE(Mandatory, TRUE);
                IF ReqAttachment.FIND('-') THEN BEGIN
                    REPEAT
                        LastEntry := LastEntry + 1;
                        AppAttachment.INIT;
                        AppAttachment."Document No." := "Application No.";
                        AppAttachment."Entry No." := LastEntry;
                        AppAttachment.Description := ReqAttachment."Required File Description";
                        AppAttachment.Section := ReqAttachment.Section;
                        AppAttachment.Mandatory := ReqAttachment.Mandatory;
                        IF NOT AppAttachment.GET("Application No.", AppAttachment."Entry No.") THEN
                            AppAttachment.INSERT;
                    UNTIL ReqAttachment.NEXT = 0;
                END;
            end;
        }
        field(5; "Other Names"; Text[30])
        {
            Description = 'Stores the other names of the applicant';
        }
        field(6; "Date Of Birth"; Date)
        {
            Description = 'Stores the date of birth of the applicant in the database';

            trigger OnValidate()
            var
                AppSetup: Record "Application Setup";
            begin
                AppSetup.GET();
                AppSetup.TESTFIELD(AppSetup."Minimum Entry Age");
                AppSetup.TESTFIELD(AppSetup."Maximum Entry Age");

                IF (TODAY - "Date Of Birth") < AppSetup."Minimum Entry Age" THEN
                    ERROR('The Minimum Age for Applicant is ' + FORMAT(AppSetup."Minimum Entry Age"));
            end;
        }
        field(7; Gender; Option)
        {
            Description = 'Stores the gender of the applicant in the database';
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(8; "Marital Status"; Option)
        {
            Description = 'Stores the marital status of the applicant in the database';
            OptionMembers = Single,Married;
        }
        field(9; Nationality; Code[20])
        {
            Description = 'Stores the nationality of the applicant in the database';
            TableRelation = "Country/Region";
        }
        field(10; "Country of Origin"; Code[20])
        {
            Description = 'Stores the country of origin in the database';
            TableRelation = "Country/Region";
        }
        field(11; "Address for Correspondence1"; Text[100])
        {
            Description = 'Stores the first line of the correspondence address';
        }
        field(12; "Address for Correspondence2"; Text[100])
        {
            Description = 'Stores the second line of the correspondence address';
        }
        field(13; "Address for Correspondence3"; Text[100])
        {
            Description = 'Stores the third line of correspondence address in the database';
        }
        field(14; "Telephone No. 1"; Code[50])
        {
            Description = 'Stores the first telephone number of the applicant';
        }
        field(15; "Telephone No. 2"; Code[50])
        {
            Description = 'Stores the second telephone number of the applicant';
        }
        field(16; "First Choice Course"; Code[30])
        {
            Description = 'Stores the first degree choice for the applicant';
            NotBlank = true;
            TableRelation = Programme.Code;

            trigger OnValidate()
            var
                LineNo: integer;
                CourseSubjects: Record "Programme Entry Subjects";
                ApplicantSubjects: Record "Application Form Academic";
                Programes: Record "Programme";
                AppDistrict: Record "Application Setup County";
            begin
                "Admitted Course" := "First Choice Course";
                // This Code Retrieve The Required Subjects For Selected Course
                LineNo := CourseSubjects.COUNT;

                ApplicantSubjects.RESET;
                ApplicantSubjects.SETRANGE(ApplicantSubjects."Application No.", "Application No.");
                IF ApplicantSubjects.FIND('-') THEN BEGIN
                    ApplicantSubjects.DELETEALL()
                END;

                CourseSubjects.RESET;
                CourseSubjects.SETRANGE(CourseSubjects.Programme, "First Choice Course");
                IF CourseSubjects.FIND('-') THEN BEGIN
                    REPEAT
                        LineNo := LineNo + 1;
                        ApplicantSubjects.INIT;
                        ApplicantSubjects."Line No." := LineNo;
                        ApplicantSubjects."Application No." := "Application No.";
                        ApplicantSubjects."Subject Code" := CourseSubjects.Subject;
                        ApplicantSubjects.Subject := CourseSubjects.Subject;
                        ApplicantSubjects.INSERT;
                    UNTIL CourseSubjects.NEXT = 0;
                END;
                // This Code Creates A Refrences No
                IF Programes.GET("First Choice Course") THEN BEGIN
                    "Refrence No" := Programes."Code"
                END;
                IF AppDistrict.GET("County Code") THEN
                    "Refrence No" := "Refrence No" + FORMAT(AppDistrict.Province);
                "Refrence No" := "Refrence No" + "Application No.";
            end;
        }
        field(17; Faculty1; Code[20])
        {
            Description = 'Stores the first faculty choice for the applicant';
        }
        field(18; "Second Choice Course"; Code[20])
        {
            Description = 'Stores the second degree choice for the applicant';
            TableRelation = Programme.Code;
        }
        field(19; Faculty2; Code[20])
        {
            Description = 'Stores the second faculty for the applicant';
        }
        field(20; "Date of Receipt"; Date)
        {
            Description = 'Stores the date of receipt of the application form from the student';
        }
        field(21; "User ID"; Code[20])
        {
            Description = 'Stores the code of the user who received the application from the applicant';
        }
        field(22; "County Code"; Code[50])
        {
            TableRelation = "Application Setup County"."Code";

            trigger OnValidate()
            var
                Programes: Record "Programme";
                DistrictSetUp: Record "Application Setup County";
                ProvinceSetUp: Record "Application Setup Provinces";

            begin
                //TS
                DistrictSetUp.RESET;
                DistrictSetUp.SETRANGE(DistrictSetUp."Code", "County Code");
                IF DistrictSetUp.FIND('-') THEN BEGIN
                    DistrictSetUp.TESTFIELD(Description);
                    DistrictSetUp.TESTFIELD(Province);
                    "County Code" := DistrictSetUp.Description;
                    Provinces := DistrictSetUp.Province;
                END;

                // This Code Creates A Refrences No
                IF Programes.GET("First Choice Course") THEN BEGIN
                    "Refrence No" := Programes."Code"
                END;

                ProvinceSetUp.RESET;
                ProvinceSetUp.SETRANGE(ProvinceSetUp.Description, Provinces);
                IF ProvinceSetUp.FIND('-') THEN BEGIN
                    "Refrence No" := "Refrence No" + ProvinceSetUp.Code
                END;

                "Refrence No" := "Refrence No" + "Application No.";
            end;
        }
        field(23; "Former School Code"; Code[200])
        {
            Description = 'Stores the code of the former school that the student attended';
        }
        field(24; "Date of Admission"; Date)
        {
            Description = 'Stores the date of admission to the former school';
        }
        field(25; "Date of Completion"; Date)
        {
            Description = 'Stores the date of completion in the former school';
        }
        field(26; "Year of Examination"; Integer)
        {
            Description = 'Stores the year of examination in the database';
        }
        field(27; "Examination Body"; Text[30])
        {
            Description = 'Stores the examination body';
        }
        field(28; "Mean Grade Acquired"; Code[20])
        {
            Description = 'Stores the mean grade acquired';
            TableRelation = "Application Setup Grade".Code;

            trigger OnValidate()
            var
                AppGrade: Record "Application Setup Grade";
            begin
                IF AppGrade.GET("Mean Grade Acquired") THEN BEGIN
                    "Points Acquired" := AppGrade.Points
                END;
            end;
        }
        field(29; "Points Acquired"; Integer)
        {
            Description = 'Stores the grade acquired';
        }
        field(30; "Principal Passes"; Integer)
        {
            Description = 'Stores the principal passes';
        }
        field(31; "Subsidiary Passes"; Integer)
        {
            Description = 'Stores the subsidiary passes';
        }
        field(32; Examination; Option)
        {
            Description = 'Stores the examination done';
            OptionCaption = 'KCSE,KCE,EACE,KACE,EAAC,UCSE,UACE,TCE,TACE,SCSE,GCE,IGCSE';
            OptionMembers = KCSE,KCE,EACE,KACE,EAAC,UCSE,UACE,TCE,TACE,SCSE,GCE,IGCSE;
        }
        field(33; "Application Form Receipt No."; Code[20])
        {
            CalcFormula = Lookup("Application Receipt"."Receipt No." WHERE(Application = FIELD("Application No.")));
            Description = 'Stores the receipt number used to pay for the application number';
            FieldClass = FlowField;
        }
        field(34; "Index Number"; Code[30])
        {
            Description = 'Stores the index number of the student in the database';
        }
        field(35; "No. Series"; Code[20])
        {
            Description = 'Stores the reference to the number series in the database';
            TableRelation = "No. Series".Code;
        }
        field(36; "HOD User ID"; Code[20])
        {
            Description = 'Stores the reference to the head of department';
        }
        field(37; "HOD Date"; Date)
        {
            Description = 'Stores the date when the HOD Makes the recommendation';
        }
        field(38; "HOD Time"; Time)
        {
            Description = 'Stores the time when the HOD makes the recommendation';
        }
        field(39; "HOD Recommendations"; Text[200])
        {
            Description = 'Stores the recomendation of the head of department';
        }
        field(40; "Dean User ID"; Code[20])
        {
            Description = 'Stores the reference to the head of department';
        }
        field(41; "Dean Date"; Date)
        {
            Description = 'Stores the date when the HOD Makes the recommendation';
        }
        field(42; "Dean Time"; Time)
        {
            Description = 'Stores the time when the HOD makes the recommendation';
        }
        field(43; "Dean Recommendations"; Text[200])
        {
            Description = 'Stores the recomendation of the head of department';
        }
        field(44; Status; Option)
        {
            Description = 'Stores the status of the application in the database';
            OptionCaption = 'New,Department,Department Rejected,Department Approved,Dean,Dean Rejected,Dean Approved,Academic Division,Admission Board,Admission Board Approved,Admission Board Rejected,Provisional Admission,Defferred,Admission Letter,No Show';
            OptionMembers = New,Department,"Department Rejected","Department Approved",Dean,"Dean Rejected","Dean Approved","Academic Division","Admission Board","Admission Board Approved","Admission Board Rejected","Provisional Admission",Defferred,"Admission Letter","No Show";
        }
        field(45; Select; Boolean)
        {
            Description = 'Enables the user to select a record to process';
        }
        field(46; "Batch No."; Code[20])
        {
            Description = 'Stores the batch number of the selected record';
        }
        field(47; "Batch Date"; Date)
        {
        }
        field(48; "Batch Time"; Time)
        {
        }
        field(49; "Admission Board Recommendation"; Text[100])
        {
        }
        field(50; "Admission Board Date"; Date)
        {
        }
        field(51; "Admission Board Time"; Time)
        {
        }
        field(52; "Admitted Course"; Code[20])
        {
            TableRelation = "Programme Semesters"."Programme Code";
        }
        field(53; "Admitted Department"; Code[20])
        {
        }
        field(54; "Deferred Until"; Date)
        {
        }
        field(55; "Date Of Meeting"; Date)
        {
        }
        field(56; "Date Of Receipt Slip"; Date)
        {
        }
        field(57; "Receipt Slip No."; Code[20])
        {
        }
        field(58; "Academic Year"; Code[20])
        {
            TableRelation = "Academic Year".Code;
        }
        field(59; "Admission No"; Code[20])
        {
        }
        field(60; "Admitted To Stage"; Code[20])
        {
            Description = 'Stores the stage  that the student is admitted to';
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD("Admitted Course"));
        }
        field(61; "Admitted Semester"; Code[20])
        {
            Description = 'Stores the semester that the student is admitted to';
            TableRelation = "Programme Semesters" WHERE("Programme Code" = FIELD("Admitted Course"));
        }
        field(62; "First Choice Stage"; Code[20])
        {
            Description = 'Stores the first stage choice for the student';
            TableRelation = "Programme Stages"."Code" WHERE("Programme Code" = FIELD("First Choice Course"));
        }
        field(63; "First Choice Semester"; Code[20])
        {
            Description = 'Stores the semester in the database';
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("First Choice Course"));
        }
        field(64; "Second Choice Stage"; Code[20])
        {
            Description = 'Stores the second choice stage';
            TableRelation = "Programme Stages"."Code" WHERE("Programme Code" = FIELD("First Choice Course"));
        }
        field(65; "Second Choice Semester"; Code[20])
        {
            Description = 'Stores the second semester stage';
            TableRelation = "Programme Semesters".Semester WHERE("Programme Code" = FIELD("Second Choice Course"));
        }
        field(66; Cohort; Code[20])
        {
            Description = 'Stores the code of the intake in the database';
            TableRelation = Intake.Code WHERE("Current" = CONST(true));

            trigger OnValidate()
            var
                IntakeRec: Record "Intake";
            begin
                IF IntakeRec.GET(Cohort) THEN BEGIN
                    IntakeRec.TESTFIELD("Academic Year");
                    "Academic Year" := IntakeRec."Academic Year";
                END;
            end;
        }
        field(67; "Settlement Type"; Code[20])
        {
            TableRelation = "Settlement Type".Code;
        }
        field(68; "ID Number"; Code[10])
        {
            Description = 'Stores the id number of the applicant in the database';
            NotBlank = true;

            trigger OnValidate()
            begin
                Apps.RESET;
                Apps.SETRANGE(Apps."ID Number", "ID Number");
                IF Apps.COUNT > 1 THEN BEGIN
                    IF CONFIRM('The ID Number has been used in a prior Application. Continue?', TRUE) = TRUE THEN BEGIN EXIT END;
                    ERROR('Application Process Cancelled.');
                END;
            end;
        }
        field(69; "Qualify For Interview"; Boolean)
        {
            Description = 'To separate those who are to be interviewed';
        }
        field(70; "Interview Oral Marks"; Decimal)
        {
            Description = 'To Store Interview Oral Marks';

            trigger OnValidate()
            begin
                "Total Interview Marks" := "Interview Oral Marks" + "Interview Written Marks";
            end;
        }
        field(71; "Interview Written Marks"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Interview Marks" := "Interview Oral Marks" + "Interview Written Marks";
            end;
        }
        field(72; "Total Interview Marks"; Decimal)
        {
        }
        field(73; Provinces; Code[50])
        {
        }
        field(74; "Refrence No"; Code[20])
        {
        }
        field(75; Title; Option)
        {
            OptionCaption = 'Mr,Ms,Mrs';
            OptionMembers = Mr,Ms,Mrs;
        }
        field(76; Rank; Integer)
        {
        }
        field(77; Admitted; Boolean)
        {
        }
        field(78; "Work Experience (Years)"; Decimal)
        {
        }
        field(79; "Interview Status"; Option)
        {
            OptionMembers = Pass,Fail;
        }
        field(80; "Interview District Rank"; Integer)
        {
        }
        field(81; "Interview Ranking Mark"; Decimal)
        {
        }
        field(82; "Final Rank"; Integer)
        {
        }
        field(83; "Admitted Status"; Option)
        {
            OptionCaption = ',Admissible Direct Entry,Not Admissible Dirrect Entry,Differed Admissable With Exception,Differed Not Admissible';
            OptionMembers = ,"Admissible Direct Entry","Not Admissible Dirrect Entry","Differed Admissable With Exception","Differed Not Admissible";
        }
        field(84; "Application Fee Excepted"; Boolean)
        {
        }
        field(85; "Application Fee Excep Reason"; Text[200])
        {
        }
        field(86; Campus; Code[20])
        {
            NotBlank = true;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(87; "Mode of Study"; Option)
        {
            NotBlank = true;
            OptionCaption = ' ,FT-Module I,PT-Module II,WK-Module III,DL-Module IV';
            OptionMembers = " ","FT-Module I","PT-Module II","WK-Module III","DL-Module IV";
        }
        field(88; "Email Address"; Text[80])
        {
        }
        field(89; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = IF ("Country of Origin" = CONST()) "Post Code"
            ELSE IF ("Country of Origin" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("Country of Origin"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                //TODOPostCode.ValidatePostCode(City,"Post Code",County,"Country of Origin",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(90; County; Text[30])
        {
            Caption = 'County';
        }
        field(91; City; Text[30])
        {
        }
        field(92; "Admissible Status"; Code[20])
        {
            TableRelation = "Admissable Code Setup";
        }
        field(93; "Payments By"; Code[20])
        {
            TableRelation = "Payment By".Code;
        }
        field(94; "Student No"; Code[20])
        {
            CalcFormula = Lookup("Admission Form Header"."Registration No" WHERE("Application No." = FIELD("Application No.")));
            FieldClass = FlowField;
        }
        field(95; "Former School"; Code[100])
        {
        }
        field(96; Comment; Text[200])
        {
        }
        field(97; "Semester Filter"; Code[20])
        {
            CalcFormula = Lookup("Course Registration".Semester WHERE("Student No." = FIELD("Student No")));
            FieldClass = FlowField;
            TableRelation = Semester.Code;
        }
        field(98; "User Name"; Code[100])
        {
            Editable = false;
        }
        field(99; Password; Text[250])
        {
            Editable = false;
        }
        field(100; "Confirmation Code"; Text[250])
        {
            Editable = false;
        }
        field(101; Confirmed; Boolean)
        {
            Editable = true;
        }
        field(102; Email; Text[100])
        {
        }
        field(103; "Registered By"; Code[20])
        {
        }
        field(104; "A Level"; Code[100])
        {
        }
        field(105; "Programme Level"; Option)
        {
            OptionCaption = ' ,Certificate,Diploma,Advance Diploma,Degree,Masters,PHD';
            OptionMembers = " ",Certificate,Diploma,"Advance Diploma",Degree,Masters,PHD;
        }
        field(106; "Club Information"; Text[30])
        {
        }
        field(107; Sports; Text[30])
        {
        }
        field(108; "Leadeship Position"; Text[30])
        {
        }
        field(109; "Club Code"; Code[10])
        {
            TableRelation = "Club Information";

            trigger OnValidate()
            begin
                IF ClubInfo.GET("Club Code") THEN
                    "Club Information" := ClubInfo.Descritpion
                ELSE
                    "Club Information" := '';
            end;
        }
        field(110; "Sport Code"; Code[10])
        {
            TableRelation = Sports;

            trigger OnValidate()
            begin
                IF SportInfo.GET("Sport Code") THEN
                    Sports := SportInfo.Descritpion
                ELSE
                    Sports := '';
            end;
        }
        field(112; "Leadership Code"; Code[10])
        {
            TableRelation = "Leadership Information";

            trigger OnValidate()
            begin
                IF LeadershipInfo.GET("Leadership Code") THEN
                    "Leadeship Position" := LeadershipInfo.Descritpion
                ELSE
                    "Leadeship Position" := '';
            end;
        }
        field(113; "Disability Status"; Option)
        {
            OptionCaption = ' ,No,true';
            OptionMembers = " ",No,Yes;
        }
        field(114; "Provisional Admission"; Boolean)
        {

            trigger OnValidate()
            begin
                GenSetup.GET;
                GenSetup.TESTFIELD("Provisional Admission Period");

                "End of Provisional" := CALCDATE(GenSetup."Provisional Admission Period", "Application Date");
            end;
        }
        field(115; "End of Provisional"; Date)
        {
        }
        field(50000; "Exempted By UserID"; Code[20])
        {
        }
        field(50001; "Gurdian Name"; Text[100])
        {
        }
        field(50002; "Gurdian Relationship"; Code[20])
        {
            TableRelation = Relative;
        }
        field(50003; "Gurdian Contacts"; Code[20])
        {
        }
        field(50004; "Government Sponsered?"; Boolean)
        {
        }
        field(50005; "Continuing Student No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer WHERE("Customer Type" = FILTER(Student));

            trigger OnValidate()
            begin
                IF "Continuing Student No." <> '' THEN BEGIN
                    AdmissionHeader.RESET;
                    AdmissionHeader.SETRANGE("Registration No", "Continuing Student No.");
                    //AdmissionHeader.SETRANGE("Application No.","Continuing Student No.");
                    IF AdmissionHeader.FIND('-') THEN BEGIN

                        IF Apps.GET(AdmissionHeader."Application No.") THEN BEGIN
                            //Rec.TRANSFERFIELDS(Apps);
                            Surname := Apps.Surname;
                            "Other Names" := Apps."Other Names";
                            Gender := Apps.Gender;
                            "Marital Status" := Apps."Marital Status";
                            Nationality := Apps.Nationality;
                            "Country of Origin" := Apps."Country of Origin";
                            "Address for Correspondence1" := Apps."Address for Correspondence1";
                            "Address for Correspondence2" := Apps."Address for Correspondence2";
                            "Address for Correspondence3" := Apps."Address for Correspondence3";
                            "Telephone No. 1" := Apps."Telephone No. 1";
                            "Telephone No. 2" := Apps."Telephone No. 2";
                            "County Code" := Apps."County Code";
                            "Former School Code" := Apps."Former School Code";
                            "Date of Admission" := Apps."Date of Admission";
                            "Date of Completion" := Apps."Date of Completion";
                            "Year of Examination" := Apps."Year of Examination";
                            "Examination Body" := Apps."Examination Body";
                            "Mean Grade Acquired" := Apps."Mean Grade Acquired";
                            "Points Acquired" := Apps."Points Acquired";
                            "Subsidiary Passes" := "Subsidiary Passes";
                            Examination := Apps.Examination;
                            "Index Number" := Apps."Index Number";
                            "Post Code" := Apps."Post Code";
                            County := Apps.County;
                            "County Code" := Apps."County Code";
                            "ID Number" := Apps."ID Number";
                            Title := Apps.Title;
                            "Mean Grade Acquired" := Apps."Mean Grade Acquired";
                            "Points Acquired" := Apps."Points Acquired";
                            Provinces := Apps.Provinces;
                            City := Apps.City;
                            Examination := Apps.Examination;
                            "Examination Body" := Apps."Examination Body";
                            //Rec."Application No.":=Apps."Application No.";
                            "Existing Student" := TRUE;

                        END;
                    END;

                END;


                IF "Continuing Student No." = '' THEN BEGIN

                    Surname := '';
                    "Other Names" := '';
                    Gender := Apps.Gender;
                    //"Marital Status":='';
                    Nationality := '';
                    "Country of Origin" := '';
                    "Address for Correspondence1" := '';
                    "Address for Correspondence2" := '';
                    "Address for Correspondence3" := '';
                    "Telephone No. 1" := '';
                    "Telephone No. 2" := '';
                    "County Code" := '';
                    "Former School Code" := '';
                    //"Date of Admission":='';
                    //"Date of Completion":='';
                    //"Year of Examination":='';
                    "Examination Body" := '';
                    "Mean Grade Acquired" := '';
                    "Points Acquired" := 0;
                    "Subsidiary Passes" := 0;
                    //Examination:='';
                    "Index Number" := '';
                    "Post Code" := '';
                    County := '';
                    "County Code" := '';
                    "ID Number" := '';
                    // Title:='';
                    "Mean Grade Acquired" := '';
                    //"Points Acquired":='';
                    Provinces := '';
                    City := '';
                    //Examination:='';
                    "Examination Body" := '';
                    //Rec."Application No.":=Apps."Application No.";
                    "Existing Student" := FALSE;

                END;

            end;
        }
        field(50006; "Admission Letter Sent"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Existing Student"; Boolean)
        {

            trigger OnValidate()
            begin
                IF NOT "Existing Student" THEN BEGIN
                    "Continuing Student No." := '';
                    VALIDATE("Continuing Student No.");
                END;
            end;
        }
        field(50008; "Online Application"; Boolean)
        {
        }
        field(50009; "Application Status"; Option)
        {
            OptionCaption = 'Open,Pending Approval,Approved/Shortlisted,Rejected,Provisional Admission,Admitted,Cancelled';
            OptionMembers = Open,"Pending Approval","Approved/Shortlisted",Rejected,"Provisional Admission",Admitted,Cancelled;

            trigger OnValidate()
            begin
                IF "Application Status" = "Application Status"::"Pending Approval" THEN
                    SendApplicationForm;

                IF "Application Status" = "Application Status"::"Provisional Admission" THEN
                    SendProvAdmissionLetter;
            end;
        }
        field(50010; "Application Form Sent"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Application No.")
        {
        }
        key(Key2; "County Code", "Total Interview Marks")
        {
        }
        key(Key3; Provinces, "Interview Ranking Mark")
        {
        }
        key(Key4; "First Choice Course", "Points Acquired")
        {
        }
        key(Key5; "Points Acquired")
        {
        }
        key(Key6; Provinces, "County Code", "Points Acquired")
        {
        }
        key(Key7; Surname)
        {
        }
        key(Key8; "Interview Ranking Mark", Provinces)
        {
        }
        key(Key9; Provinces, "Interview District Rank")
        {
        }
        key(Key10; "Other Names")
        {
        }
        key(Key11; "Former School")
        {
        }
        key(Key12; "County Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        IF "Application No." = '' THEN BEGIN
            AppSetup.GET;
            AppSetup.TESTFIELD("Application Form Nos.");
            NoSeriesMgt.InitSeries(AppSetup."Application Form Nos.", xRec."No. Series", 0D, "Application No.", "No. Series");
        END;

        //Date:=TODAY;
        "Application Date" := TODAY;
        "Academic Year" := AppSetup."Current Academic Year";
    end;

    var
        AppSetup: Record "Application Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Apps: Record "Application Form Header";
        AppGrade: Record "Application Setup Grade";
        DistrictSetUp: Record "Application Setup County";
        ProvinceSetUp: Record "Application Setup Provinces";
        CourseSubjects: Record "Programme Entry Subjects";
        ApplicantSubjects: Record "Application Form Academic";
        LineNo: Integer;
        Programes: Record "Programme";
        AppDistrict: Record "Application Setup County";
        PostCode: Record "Post Code";
        IntakeRec: Record "Intake";
        AdmissionHeader: Record "Admission Form Header";
        ApplicationFormAcademic: Record "Application Form Academic";
        AppFormAcad: Record "Application Form Academic";
        ApplicationFormEmployment: Record "Application Form Employment";
        AppFormEmp: Record "Application Form Employment";
        ApplicationFormQualification: Record "Application Form Qualification";
        AppFormQua: Record "Application Form Qualification";
        ClubInfo: Record "Club Information";
        SportInfo: Record "Sports";
        LeadershipInfo: Record "Leadership Information";
        GenSetup: Record "General Set-Up";

    procedure SendApplicationForm()
    var
        AdmissionLetterRpt: Report "Admission Letter-Provisional";
        AdmissionFormHeaderRec: Record "Application Form Header";
        ApplicationForm: Report "Online Application Form";
        //MTP: Record "SMTP Mail Setup";
        FileName: Text;
        Body: Text;
        FilePath: Text;
        Subject: Text;
        //SMTPMail: Codeunit "SMTP Mail";
        EmailAddress: Text;
    begin
        GenSetup.GET;

        //TODO 
        /* IF GenSetup."Auto Send Application Letter" THEN BEGIN

           GenSetup.TESTFIELD("File Path");

         AdmissionFormHeaderRec.RESET;
         AdmissionFormHeaderRec.SETRANGE("Application No.","Application No.");
         AdmissionFormHeaderRec.SETRANGE("Online Application",TRUE);
         IF AdmissionFormHeaderRec.FINDFIRST THEN BEGIN

           IF AdmissionFormHeaderRec.Email <> '' THEN
           EmailAddress:=AdmissionFormHeaderRec.Email
           ELSE
           IF AdmissionFormHeaderRec."Email Address" <> '' THEN
           EmailAddress:=AdmissionFormHeaderRec."Email Address";

         FileName:=Surname+'_Application_Form.pdf';
         FilePath:=GenSetup."File Path"+FileName;

         ApplicationForm.SETTABLEVIEW(AdmissionFormHeaderRec);
         //TODO IF FILE.EXISTS(FilePath) THEN
         //   FILE.ERASE(FilePath);
         // ApplicationForm.SAVEASPDF(FilePath);

         IF EmailAddress <> '' THEN BEGIN
         Subject:='Application Form for -'+Surname+''+"Other Names";
         SMTP.GET;
         //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
         SMTPMail.CreateMessage('KCA',SMTP."User ID",EmailAddress,Subject,'',TRUE);
           SMTPMail.AppendBody('Dear'+' '+Surname+',');
           SMTPMail.AppendBody('<br><br>');
           Body:='Herein, Please find  attached your application details';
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
           SMTPMail.AddAttachment(FilePath,FileName);
           SMTPMail.AddCC(GenSetup."Registrar Email");
           SMTPMail.Send;
           AdmissionFormHeaderRec."Application Form Sent":=TRUE;
           AdmissionFormHeaderRec.MODIFY;
         MESSAGE('Provisional Admission Letter successfully sent');
         END;

         END;
         END;*/
    end;

    procedure SendProvAdmissionLetter()
    var
        AdmissionLetterRpt: Report "Admission Letter-Prov_Logo";
        //AdmissionFormHeaderRec: Record "Consolidated-PHD";
        //SMTP: Record "SMTP Mail Setup";
        FileName: Text;
        Body: Text;
        FilePath: Text;
        Subject: Text;
        //SMTPMail: Codeunit "SMTP Mail";
        EmailAddress: Text;
    begin
        //TODO  GenSetup.GET;

        /*IF GenSetup."Auto Send Application Letter" THEN BEGIN

          GenSetup.TESTFIELD("File Path");

        AdmissionFormHeaderRec.RESET;
        AdmissionFormHeaderRec.SETRANGE("Application No.","Application No.");
        AdmissionFormHeaderRec.SETRANGE("Online Application",TRUE);
        IF AdmissionFormHeaderRec.FINDFIRST THEN
          BEGIN

          IF AdmissionFormHeaderRec.Email <> '' THEN
          EmailAddress:=AdmissionFormHeaderRec.Email
          ELSE
          IF AdmissionFormHeaderRec."Email Address" <> '' THEN
          EmailAddress:=AdmissionFormHeaderRec."Email Address";

        FileName:=Surname+'_ProvisionalAdmission_Letter.pdf';
        FilePath:=GenSetup."File Path"+FileName;

        AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
        //TODO IF FILE.EXISTS(FilePath) THEN
        //   FILE.ERASE(FilePath);
        // AdmissionLetterRpt.SAVEASPDF(FilePath);

        IF EmailAddress <> '' THEN BEGIN
        Subject:='Admission Letter for -'+Surname+''+"Other Names";
        SMTP.GET;
        //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
        SMTPMail.CreateMessage('KCA',SMTP."User ID",EmailAddress,Subject,'',TRUE);
          SMTPMail.AppendBody('Dear'+' '+Surname+',');
          SMTPMail.AppendBody('<br><br>');
          Body:='Herein, Please find  attached provisional  admission letter';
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
          SMTPMail.AddAttachment(FilePath,FileName);
          SMTPMail.AddCC(GenSetup."Registrar Email");
          SMTPMail.Send;
          AdmissionFormHeaderRec."Admission Letter Sent":=TRUE;
          AdmissionFormHeaderRec.MODIFY;
        MESSAGE('Provisional Admission Letter successfully sent');
        END;
        END;
        END;*/
    end;
}

