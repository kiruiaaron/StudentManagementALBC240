table 51523284 "HR Job Applications"
{
    Caption = 'HR Job Applications';
    DrillDownPageID = 51523447;
    LookupPageID = 51523447;

    fields
    {
        field(1;"Application No";Code[10])
        {

            trigger OnValidate()
            begin
                //GENERATE NEW NUMBER FOR THE DOCUMENT
                IF  "Application No" = '' THEN BEGIN
                  HRSetup.GET;
                  HRSetup.TESTFIELD(HRSetup."Job Application Nos");
                  NoSeriesMgt.InitSeries(HRSetup."Job Application Nos",xRec."No. Series",0D,"Application No","No. Series");
                END;

                "Date Applied":=TODAY;
            end;
        }
        field(2;"First Name";Text[100])
        {
        }
        field(3;"Middle Name";Text[50])
        {
        }
        field(4;"Last Name";Text[50])
        {

            trigger OnValidate()
            var
                Reason: Text[30];
            begin
            end;
        }
        field(5;Initials;Text[15])
        {
        }
        field(7;"Search Name";Code[50])
        {
        }
        field(8;"Postal Address";Text[80])
        {
        }
        field(9;"Residential Address";Text[80])
        {
        }
        field(10;City;Text[30])
        {
        }
        field(11;"Post Code";Code[20])
        {
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(12;County;Text[30])
        {
        }
        field(13;"Home Phone Number";Text[30])
        {
        }
        field(14;"Cell Phone Number";Text[30])
        {
        }
        field(15;"Work Phone Number";Text[30])
        {
        }
        field(16;"Ext.";Text[7])
        {
        }
        field(17;"E-Mail";Text[80])
        {
        }
        field(19;Picture;BLOB)
        {
            SubType = Bitmap;
        }
        field(20;"ID Number";Text[30])
        {

            trigger OnValidate()
            begin
                /*HRJobApp.RESET;
                HRJobApp.SETRANGE(HRJobApp."ID Number","ID Number");
                IF HRJobApp.FIND('-') THEN BEGIN
                  ERROR('This ID Number has been used in a prior Job Application.');
                END;
                */

            end;
        }
        field(21;Gender;Option)
        {
            OptionMembers = Male,Female;
        }
        field(22;"Country Code";Code[10])
        {
            TableRelation = "Country/Region";
        }
        field(23;Status;Option)
        {
            OptionCaption = 'Pending,Submitted,Shortlisting,Interviewing,Regret,Offered,Declined,Accepted';
            OptionMembers = Pending,Submitted,Shortlisting,Interviewing,Regret,Offered,Declined,Accepted;
        }
        field(24;Comment;Boolean)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(25;"Fax Number";Text[30])
        {
        }
        field(26;"Marital Status";Option)
        {
            OptionMembers = " ",Single,Married,Separated,Divorced,"Widow(er)",Other;
        }
        field(27;"Ethnic Origin";Option)
        {
            OptionMembers = African,Indian,White,Coloured;
        }
        field(28;"First Language (R/W/S)";Code[10])
        {
        }
        field(29;"Driving Licence";Code[10])
        {
        }
        field(30;Disabled;Option)
        {
            OptionMembers = No,Yes," ";
        }
        field(31;"Health Assesment?";Boolean)
        {
        }
        field(32;"Health Assesment Date";Date)
        {
        }
        field(33;"Date Of Birth";Date)
        {

            trigger OnValidate()
            begin
                IF "Date Of Birth" >=TODAY THEN BEGIN
                    ERROR('Date of Birth cannot be after %1',TODAY);
                END;
            end;
        }
        field(34;Age;Text[80])
        {
        }
        field(35;"Second Language (R/W/S)";Code[10])
        {
        }
        field(36;"Additional Language";Code[10])
        {
        }
        field(37;"Primary Skills Category";Option)
        {
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(38;Level;Option)
        {
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7";
        }
        field(39;"Termination Category";Option)
        {
            OptionMembers = " ",Resignation,"Non-Renewal Of Contract",Dismissal,Retirement,Death,Other;

            trigger OnValidate()
            var
                "Lrec Resource": Record "156";
                OK: Boolean;
            begin
            end;
        }
        field(40;"Postal Address2";Text[30])
        {
        }
        field(41;"Postal Address3";Text[20])
        {
        }
        field(42;"Residential Address2";Text[30])
        {
        }
        field(43;"Residential Address3";Text[20])
        {
        }
        field(44;"Post Code2";Code[20])
        {
            TableRelation = "Post Code";
        }
        field(45;Citizenship;Code[10])
        {
            TableRelation = "Country/Region".Code;

            trigger OnValidate()
            begin
                Country.RESET;
                Country.SETRANGE(Country.Code,Citizenship);
                IF Country.FIND('-') THEN
                BEGIN
                    "Citizenship Details":=Country.Name;
                END;
            end;
        }
        field(46;"Disabling Details";Text[50])
        {
        }
        field(47;"Disability Grade";Text[30])
        {
        }
        field(48;"Passport Number";Text[30])
        {
        }
        field(49;"2nd Skills Category";Option)
        {
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(50;"3rd Skills Category";Option)
        {
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(51;Region;Code[10])
        {
            TableRelation = "Application Setup County".Code;
        }
        field(52;"First Language Read";Boolean)
        {
        }
        field(53;"First Language Write";Boolean)
        {
        }
        field(54;"First Language Speak";Boolean)
        {
        }
        field(55;"Second Language Read";Boolean)
        {
        }
        field(56;"Second Language Write";Boolean)
        {
        }
        field(57;"Second Language Speak";Boolean)
        {
        }
        field(58;"PIN Number";Code[20])
        {
        }
        field(59;"Job Applied For";Text[30])
        {
            Editable = false;

            trigger OnValidate()
            begin
                
                /*Jobs.RESET;
                Jobs.SETRANGE(Jobs."Job ID","Job Applied For");
                IF Jobs.FIND('-') THEN
                "Job Applied for Description":=Jobs."Job Description";
                */

            end;
        }
        field(60;"Employee Requisition No";Code[20])
        {
            TableRelation = "HR Employee Requisitions"."Requisition No." WHERE (Closed=CONST(false),
                                                                                Status=CONST(Approved));

            trigger OnValidate()
            begin

                HREmpReq.RESET;
                HREmpReq.SETRANGE(HREmpReq."Requisition No.","Employee Requisition No");
                IF HREmpReq.FIND('-') THEN
                "Job Applied For":=HREmpReq."Job ID";
                "Job Applied for Description":=HREmpReq."Job Description";
            end;
        }
        field(61;"Total Score";Decimal)
        {
            Editable = false;
        }
        field(62;Shortlist;Boolean)
        {
            Editable = false;
        }
        field(63;Qualified;Boolean)
        {
            Editable = false;
        }
        field(64;Stage;Code[20])
        {
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(65;"No. Series";Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(66;"Employee No";Code[20])
        {
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                /*//COPY EMPLOYEE DETAILS FROM EMPLOYEE TABLE
                Employee.RESET;
                IF Employee.GET("Employee No") THEN BEGIN
                "First Name":=Employee."First Name";
                "Middle Name":=Employee."Middle Name";
                "Last Name":=Employee."Last Name";
                "Search Name":=Employee."Search Name";
                "Postal Address":=Employee."Postal Address";
                "Residential Address":=Employee."Residential Address";
                City:=Employee.City;
                "Post Code":=Employee."Post Code";
                County:=Employee.County;
                "Home Phone Number":=Employee."Home Phone Number";
                "Cell Phone Number":=Employee."Cellular Phone Number";
                "Work Phone Number":=Employee."Work Phone Number";
                "Ext.":=Employee."Ext.";
                "E-Mail":=Employee."E-Mail";
                "ID Number":=Employee."ID Number";
                Gender:=Employee.Gender;
                "Country Code":=Employee.Citizenship;
                "Fax Number":=Employee."Fax Number";
                "Marital Status":=Employee."Marital Status";
                "Ethnic Origin":=Employee."Ethnic Origin";
                "First Language (R/W/S)":=Employee."First Language (R/W/S)";
                //"Driving Licence":=Employee."Has Driving Licence";
                Disabled:=Employee.Disabled;
                "Health Assesment?":=Employee."Health Assesment?";
                "Health Assesment Date":=Employee."Health Assesment Date";
                "Date Of Birth":=Employee."Date Of Birth";
                Age:=Employee.Age;
                "Second Language (R/W/S)":=Employee."Second Language (R/W/S)";
                "Additional Language":=Employee."Additional Language";
                "Postal Address2":=Employee."Postal Address";
                "Postal Address3":=Employee."Post Code";
                "Residential Address2":=Employee."Residential Address";
                //"Residential Address3":=Employee."Residential Address 3";
                "Post Code2":=Employee."Post Code";
                Citizenship:=Employee.Citizenship;
                "Passport Number":=Employee."Passport Number";
                "First Language Read":=Employee."First Language Read";
                "First Language Write":=Employee."First Language Write";
                "First Language Speak":=Employee."First Language Speak";
                "Second Language Read":=Employee."Second Language Read";
                "Second Language Write":=Employee."Second Language Write";
                "Second Language Speak":=Employee."Second Language Speak";
                "PIN Number":=Employee."PIN Number";
                
                "Applicant Type":="Applicant Type"::Internal;
                MODIFY;
                
                            //DELETE QUALIFICATIONS PREVIOUSLY COPIED
                            AppQualifications.RESET;
                            AppQualifications.SETRANGE(AppQualifications."Application No","Application No");
                            IF AppQualifications.FIND('-') THEN
                            AppQualifications.DELETEALL;
                
                            //GET EMPL0YEE QUALIFICATIONS
                            EmpQualifications.RESET;
                            EmpQualifications.SETRANGE(EmpQualifications."Employee No.",Employee."No.");
                            IF EmpQualifications.FIND('-') THEN
                            EmpQualifications.FINDFIRST;
                            BEGIN
                            AppQualifications.RESET;
                
                                REPEAT
                                AppQualifications.INIT;
                                AppQualifications."Application No":="Application No";
                                AppQualifications."Employee No.":="Employee No";
                                AppQualifications."Qualification Type":=EmpQualifications."Qualification Type";
                                AppQualifications."Qualification Code":=EmpQualifications."Qualification Code";
                                AppQualifications."Qualification Description":=EmpQualifications."Qualification Description";
                                AppQualifications."From Date":=EmpQualifications."From Date";
                                AppQualifications."To Date":=EmpQualifications."To Date";
                                AppQualifications.Type:=EmpQualifications.Type;
                                AppQualifications."Institution/Company":=EmpQualifications."Institution/Company";
                                AppQualifications.INSERT();
                
                                UNTIL EmpQualifications.NEXT = 0;
                            END
                END;
                
                {
                END ELSE BEGIN
                "First Name":='';
                "Middle Name":='';
                "Last Name":='';
                "Search Name":='';
                "Postal Address":='';
                "Residential Address":='';
                City:=Employee.City;
                "Post Code":='';
                County:='';
                "Home Phone Number":='';
                "Cell Phone Number":='';
                "Work Phone Number":='';
                "Ext.":='';
                "E-Mail":='';
                "ID Number":='';
                
                "Country Code":='';
                "Fax Number":='';
                
                "First Language (R/W/S)":='';
                //"Driving Licence":=Employee."Has Driving Licence";
                
                "Health Assesment Date":=0D;
                "Date Of Birth":=0D;
                Age:='';
                "Second Language (R/W/S)":='';
                "Additional Language":='';
                "Postal Address2":='';
                "Postal Address3":='';
                "Residential Address2":='';
                "Residential Address3":='';
                "Post Code2":='';
                Citizenship:='';
                "Passport Number":='';
                "First Language Read":=FALSE;
                "First Language Write":=FALSE;
                "First Language Speak":=FALSE;
                "Second Language Read":=FALSE;
                "Second Language Write":=FALSE;
                "Second Language Speak":=FALSE;
                "PIN Number":='';
                
                "Applicant Type":="Applicant Type"::External;
                MODIFY;
                
                //DELETE QUALIFICATIONS PREVIOUSLY COPIED
                AppQualifications.RESET;
                AppQualifications.SETRANGE(AppQualifications."Application No","Application No");
                IF AppQualifications.FIND('-') THEN
                AppQualifications.DELETEALL;
                
                //DELETE APPLICANT REFEREES
                AppRefferees.RESET;
                AppRefferees.SETRANGE(AppRefferees."Job Application No","Application No");
                IF AppRefferees.FIND('-') THEN
                AppRefferees.DELETEALL;
                
                //DELETE APPLICANT HOBBIES
                AppHobbies.RESET;
                AppHobbies.SETRANGE(AppHobbies."Job Application No","Application No");
                IF AppHobbies.FIND('-') THEN
                AppHobbies.DELETEALL;
                
                END;
                }
                */

            end;
        }
        field(67;"Applicant Type";Option)
        {
            Editable = false;
            OptionCaption = 'External,Internal';
            OptionMembers = External,Internal;
        }
        field(68;"Interview Invitation Sent";Boolean)
        {
            Editable = false;
        }
        field(69;"Date Applied";Date)
        {
        }
        field(70;"Citizenship Details";Text[60])
        {
        }
        field(71;"Date of Interview";Date)
        {
        }
        field(72;"From Time";Time)
        {
        }
        field(73;"To Time";Time)
        {
        }
        field(74;Venue;Text[30])
        {
        }
        field(75;"Interview Type";Option)
        {
            OptionCaption = 'Writen,Practicals,Oral,Oral&Written';
            OptionMembers = Writen,Practicals,Oral,"Oral&Written";
        }
        field(76;Select;Boolean)
        {
        }
        field(77;"Job Applied for Description";Text[100])
        {
        }
        field(78;"Selection Count";Integer)
        {
        }
        field(79;"Marked For Interview(Stage1)";Boolean)
        {
        }
        field(80;"Marked For Interview(Stage2)";Boolean)
        {
        }
        field(81;"Qualified To Hire";Boolean)
        {
        }
        field(82;"Room No";Text[30])
        {
        }
        field(83;Floor;Text[30])
        {
        }
        field(84;"User Name";Text[40])
        {
        }
        field(85;Employed;Boolean)
        {
        }
        field(86;"Applicant No.";Code[30])
        {
            TableRelation = Applicants."No.";
        }
        field(140;Image;Media)
        {
            Caption = 'Image';
            DataClassification = ToBeClassified;
            ExtendedDatatype = Person;
        }
        field(141;"Job Advert No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Advertising Header"."No." WHERE (Status=FILTER(Released));

            trigger OnValidate()
            begin
                IF JobAdvert.GET("Job Advert No.") THEN BEGIN
                  "Employee Requisition No":=JobAdvert."Requisition No.";
                  "Job Applied For":=JobAdvert."Job ID";
                  "Job Applied for Description":=JobAdvert."Job Description";
                 END ELSE BEGIN
                    "Employee Requisition No":='';
                  "Job Applied For":='';
                  "Job Applied for Description":='';
                    END;
            end;
        }
        field(142;"Attachment 1";BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(143;"Current Salary";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(144;"Expected Salary";Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(145;"Disability Code";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Disability Status".Code;

            trigger OnValidate()
            begin
                IF DisStatus.GET("Disability Code") THEN
                "Disabling Details":=DisStatus.Description
                ELSE "Disabling Details":= '';
            end;
        }
        field(146;"Ethnic Code";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Tribe.Code;
        }
        field(147;"Attachment 2";BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(148;"Attachment 3";BLOB)
        {
            DataClassification = ToBeClassified;
        }
        field(149;"Attachment 4";BLOB)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Application No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        DeleteRelatedLinks();//Added by James W
    end;

    trigger OnInsert()
    begin
        //GENERATE NEW NUMBER FOR THE DOCUMENT
        IF  "Application No" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Job Application Nos");
          NoSeriesMgt.InitSeries(HRSetup."Job Application Nos",xRec."No. Series",0D,"Application No","No. Series");
        END;

        "Date Applied":=TODAY;
    end;

    var
        HREmpReq: Record "51523283";
        Employee: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        EmpQualifications: Record "5203";
        Country: Record "Country/Region";
        Jobs: Record "51523050";
        JobAdvert: Record "51523148";
        DisStatus: Record "51523292";

    procedure FullName(): Text[100]
    begin
        IF "Middle Name" = '' THEN
          EXIT("First Name" + ' ' + "Last Name")
        ELSE
          EXIT("First Name" + ' ' + "Middle Name" + ' ' + "Last Name");
    end;

    local procedure DeleteRelatedLinks()
    var
        JobApplicationQualification: Record "Job Application Qualification";
        JobApplicationExperience: Record "Job Application Experience";
        JobApplicationReferee: Record "51523247";
        JobApplicantsCommentsView: Record "51523250";
        JobApplicationDocumentLink: Record "51523248";
    begin
        JobApplicationQualification.RESET;
        JobApplicationQualification.SETRANGE("Application No.","Application No");
        JobApplicationQualification.DELETEALL;

        JobApplicationExperience.RESET;
        JobApplicationExperience.SETRANGE("Application No.","Application No");
        JobApplicationExperience.DELETEALL;

        JobApplicationReferee.RESET;
        JobApplicationReferee.SETRANGE(No,"Application No");
        JobApplicationReferee.DELETEALL;

        JobApplicationDocumentLink.RESET;
      //todo  JobApplicationDocumentLink.SETRANGE("Application No","Application No");
        JobApplicationDocumentLink.DELETEALL;

        JobApplicantsCommentsView.RESET;
        JobApplicantsCommentsView.SETRANGE("Application No","Application No");
        JobApplicantsCommentsView.DELETEALL;
    end;
}

