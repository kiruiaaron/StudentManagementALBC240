table 51523156 "Enquiry Header"
{

    fields
    {
        field(1; "Enquiry No."; Code[20])
        {
            Caption = 'Application No';
            Description = 'Stores the unique identifier of the enquiry in the database';
        }
        field(2; "Enquiry Date"; Date)
        {
            Description = 'Stores the date of the enquiry in the database';
        }
        field(3; "Name(Surname First)"; Text[60])
        {
            Description = 'Stores the name of the person making the enquiry in the database. Starting with the surname first';
            NotBlank = true;
        }
        field(4; "Date of Birth"; Date)
        {
            Description = 'Stores the date of birth of the person making the enquiry in the database';

            trigger OnValidate()
            begin
                IF "Date of Birth" > CALCDATE('-10Y', TODAY) THEN
                    //ERROR('Invalid Date Of Birth.');
                    IF "Date of Birth" = 0D THEN
                        ERROR('Please provide the applicants date of birth');
                IF "Date of Birth" = TODAY THEN
                    ERROR('The applicants date of birth can not be today');
            end;
        }
        field(5; Gender; Option)
        {
            Description = 'Stores the gender of the person making the enquiry in the database. Can only be Male or Female no in betweens';
            OptionMembers = "Select Gender Here",Male,Female;

            trigger OnValidate()
            begin
                IF Gender = Gender::"Select Gender Here" THEN BEGIN
                    MESSAGE('Please ensure that the Gender is selected');
                END;
            end;
        }
        field(6; "Passport/National ID Number"; Text[30])
        {
            Description = 'Stores the passport or the national identity number of the person making the enquiry in the database';
            NotBlank = true;

            trigger OnValidate()
            begin
                IF "Passport/National ID Number" = '' THEN
                    MESSAGE('Passport/National ID Number cannot be empty')
                ELSE BEGIN
                    Applications.RESET;
                    Applications.SETFILTER(Applications."Passport/National ID Number", "Passport/National ID Number");
                    IF (Applications.FIND('-') AND ("Enquiry No." <> Applications."Enquiry No.")) THEN
                        MESSAGE('This Passport/ID/KNEC/B.certificate No. has already been used, enter a unique number');
                END;
            end;
        }
        field(7; "Permanent Home Address"; Text[250])
        {
            Description = 'Stores the permanent home address of the person making the enquiry in the database';

            trigger OnValidate()
            begin
                VALIDATE(Gender);
                VALIDATE("Passport/National ID Number");
            end;
        }
        field(8; "Correspondence Address"; Text[250])
        {
            Description = 'Stores the correspondence home address of the person making the enquiry in the database';
            NotBlank = true;

            trigger OnValidate()
            begin
                VALIDATE(Gender);
            end;
        }
        field(9; "Home Telephone No."; Text[30])
        {
            Description = 'Stores the home telephone number of the person in the database';

            trigger OnValidate()
            begin
                VALIDATE(Gender);
            end;
        }
        field(10; "Office Telephone No."; Text[30])
        {
            Description = 'Stores the office telephone number of the persion making the enquiry';
        }
        field(11; "Mobile Number"; Text[30])
        {
            Description = 'Stores the mobile number of the person making the enquiry in the database';
            NotBlank = true;

            trigger OnValidate()
            begin
                IF "Mobile Number" = '' THEN
                    MESSAGE('Mobile Number can not be empty');
            end;
        }
        field(12; "Fax Number"; Text[30])
        {
            Description = 'Stores the fax number of the person making the enquiry in the database';
        }
        field(13; "Email Address"; Text[100])
        {
            Description = 'Stores the email address of the person making the enquiry in the database';
        }
        field(14; Programme; Code[20])
        {
            Description = 'Stores the reference code of the programme that the person is enquiring about';
            NotBlank = true;
            TableRelation = Programme.Code;

            trigger OnValidate()
            begin
                //Default Stage and semeter
                ProgStages.RESET;
                ProgStages.SETRANGE(ProgStages."Programme Code", Programme);
                IF ProgStages.FIND('-') THEN BEGIN
                    "Programme Stage" := ProgStages.Code;
                    VALIDATE("Programme Stage")
                END;


                PSemester.RESET;
                PSemester.SETRANGE(PSemester."Programme Code", Programme);
                PSemester.SETRANGE(PSemester.Current, TRUE);
                IF PSemester.FIND('-') THEN BEGIN
                    Semester := PSemester.Semester;
                    VALIDATE(Semester);
                END;
            end;
        }
        field(15; "Programme Stage"; Code[20])
        {
            Description = 'Stores the reference code of the programme stage that the person is enquiring about';
            NotBlank = true;
            TableRelation = "Programme Stages".Code WHERE("Programme Code" = FIELD(Programme));
        }
        field(16; Semester; Code[20])
        {
            Description = 'Stores the reference of the semester that the person is enquirying about';
            NotBlank = true;
            TableRelation = Semester.Code;
        }
        field(17; Status; Option)
        {
            Description = 'Stores the status of the enquiry in the database';
            OptionCaption = 'New,Pending,Admitted,Not Admitted,Admit,Admitted.,Deferred,Registered';
            OptionMembers = New,Pending,Admitted,"Not Admitted",Admit,"Admitted.",Deferred,Registered;
        }
        field(18; "No. Series"; Code[20])
        {
        }
        field(19; "Application Fee Receipt No."; Text[30])
        {
            NotBlank = true;
            //todo TableRelation = Table61008;
        }
        field(20; "Application Form Filled"; Boolean)
        {
        }
        field(21; "Student Type"; Option)
        {
            OptionCaption = 'Full Time,Part Time,Distance Learning,Weekend';
            OptionMembers = "Full Time","Part Time","Distance Learning",Weekend;
        }
        field(22; Surname; Text[20])
        {

            trigger OnValidate()
            begin
                //ensure that the surname is the first name in the full name field in relation to the student
                "Name(Surname First)" := Surname + ' ' + "Other Names";
            end;
        }
        field(23; "Other Names"; Text[40])
        {

            trigger OnValidate()
            begin
                //ensure that the surname is the first name in the full name field in relation to the student
                "Name(Surname First)" := Surname + ' ' + "Other Names";
            end;
        }
        field(24; "KSPS No"; Code[20])
        {
            CalcFormula = Lookup("Course Registration"."KSPS No." WHERE("Student No." = FIELD("Registration No")));
            FieldClass = FlowField;
        }
        field(25; "Registration No"; Code[20])
        {
        }
        field(26; "Registrar Approved"; Option)
        {
            OptionCaption = ' ,Admissible,Admissible - Direct Entry,Admissible - Exemptions,Not Admissible - Exemptions,Not Admissible,NotAdmissible - Direct Entry';
            OptionMembers = " ",Admissible,"Admissible - Direct Entry","Admissible - Exemptions","Not Admissible - Exemptions","Not Admissible","NotAdmissible - Direct Entry";
        }
        field(27; ListNo; Integer)
        {
            FieldClass = FlowFilter;
        }
        field(28; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Global Dimension 1 Code");
            end;
        }
        field(29; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Global Dimension 2 Code");
            end;
        }
        field(30; "Application  No."; Code[30])
        {
        }
        field(31; "Converted To Application"; Boolean)
        {
        }
        field(32; Closed; Boolean)
        {
        }
        field(33; "Mode of Study"; Code[20])
        {
            TableRelation = "Student Types".Code;
        }
        field(5700; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center";
        }
        field(20000; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            begin
                //PostCode.LookUpPostCode(City,"Post Code",TRUE);
            end;

            trigger OnValidate()
            begin
                //PostCode.ValidatePostCode(City,"Post Code");
            end;
        }
        field(20001; City; Text[30])
        {
            Caption = 'City';

            trigger OnLookup()
            begin
                ///PostCode.LookUpCity(City,"Post Code",TRUE);
            end;

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code");
            end;
        }
        field(20002; Campus; Code[50])
        {
            NotBlank = true;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                TESTFIELD(Campus);
            end;
        }
        field(50000; "How You knew about us"; Code[50])
        {
            TableRelation = "Appraisal Format Header".Header;
        }
        field(50001; "Inquiry Mode"; Option)
        {
            OptionCaption = ' ,Phone,Email,Online,Physical,Fax';
            OptionMembers = " ",Phone,Email,Online,Physical,Fax;
        }
        field(50002; Nationality; Code[50])
        {
            Description = 'Stores the nationality of the applicant in the database';
            TableRelation = "Country/Region".Code;
        }
        field(50004; "Query"; Text[250])
        {
        }
        field(50009; "Knew University Thru"; Text[30])
        {
            TableRelation = "Appraisal Format Header".Header;
        }
        field(50010; "Introduced By"; Option)
        {
            OptionCaption = ' ,Staff,Student,Newspaper,Website,Radio,Exhibition,Church Announcement,T.V,Facebook,Twitter,Other';
            OptionMembers = " ",Staff,Student,Newspaper,Website,Radio,Exhibition,"Church Announcement","T.V",Facebook,Twitter,Other;
        }
        field(50011; "Introduction No"; Code[20])
        {
            TableRelation = IF ("Introduced By" = CONST(Staff)) Employee."No."
            ELSE IF ("Introduced By" = CONST(Student)) Customer."No.";
        }
        field(50012; "Form Serial No"; Code[20])
        {
        }
        field(50013; "Enquiry Type"; Option)
        {
            OptionCaption = 'Own Enquiry,For Other';
            OptionMembers = "Own Enquiry","For Other";
        }
        field(50014; Response; Text[250])
        {
        }
        field(50015; UserId; Code[50])
        {
        }
        field(50016; Intake; Code[50])
        {
            TableRelation = Intake.Code;
        }
    }

    keys
    {
        key(Key1; "Enquiry No.")
        {
        }
        key(Key2; Programme, "Registrar Approved")
        {
        }
        key(Key3; "Passport/National ID Number")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        /*
        IF "Date of Birth" > CALCDATE('-10Y',TODAY) THEN
        ERROR('Invalid Date Of Birth.');
        IF "Date of Birth" = 0D THEN
         ERROR('Please provide the applicants date of birth');
        IF "Date of Birth" = TODAY THEN
          ERROR('The applicants date of birth can not be today');
        */
        //10/06/08 - TONY - REQUESTED BY JMUGO
        /*
       //New,Pending,,Not Admitted,Admit,Admitted.,Deferred,Registered
       IF (Status=Status::Pending) THEN
        ERROR('Approved applications cannot be deleted');
       IF (Status=Status::Admitted) THEN
        ERROR('Approved applications cannot be deleted');
       IF (Status=Status::Admit) THEN
        ERROR('Approved applications can not be deleted');
       IF (Status=Status::Admitted) THEN
        ERROR('Approved applications can not be deleted');
       IF (Status=Status::"Admitted.") THEN
        ERROR('Approved applications can not be deleted');
       IF (Status=Status::Deferred) THEN
        ERROR('Approved applications can not be deleted');
       IF (Status=Status::Registered) THEN
        ERROR('Approved applications can not be deleted');
        */

    end;

    trigger OnInsert()
    begin

        IF "Enquiry No." = '' THEN BEGIN
            GLSetup.GET;
            GLSetup.TESTFIELD("Enquiry Nos");
            NoSeriesMgt.InitSeries(GLSetup."Enquiry Nos", xRec."No. Series", 0D, "Enquiry No.", "No. Series");
        END;
    end;

    trigger OnModify()
    begin

        /*
        IF Status = xRec.Status THEN BEGIN
        IF Status = Status::Admitted THEN
         ERROR('Posted applications can not be edited');
        END;
        */

    end;

    trigger OnRename()
    begin

        IF "Date of Birth" > CALCDATE('-10Y', TODAY) THEN
            ERROR('Invalid Date Of Birth.');
        IF "Date of Birth" = 0D THEN
            ERROR('Please provide the applicants date of birth');
        IF "Date of Birth" = TODAY THEN
            ERROR('The applicants date of birth can not be today');
    end;

    var
        GLSetup: Record "General Set-Up";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        PostCode: Record 225;
        Applications: Record "Enquiry Header";
        Receipts: Record "Application Receipt OLD";
        ProgStages: Record "Programme Stages";
        PSemester: Record "Programme Semesters";
        DimMgt: Codeunit 408;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber, ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::"Enquiry Header", "Enquiry No.", FieldNumber, ShortcutDimCode);
        MODIFY;
    end;
}

