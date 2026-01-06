table 51523376 "Candidate Interview Line"
{

    fields
    {
        field(1;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Shortlisting,Interview Invitation,Interview';
            OptionMembers = Shortlisting,"Interview Invitation",Interview;
        }
        field(2;"Document No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Source Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Previous Interview,Final Shortlisting';
            OptionMembers = " ","Previous Interview","Final Shortlisting";
        }
        field(4;"Source Document No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Application No.";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Job Applications";

            trigger OnValidate()
            var
                JobApplications: Record "HR Job Applications";
            begin
                JobApplications.RESET;
                JobApplications.SETRANGE("Application No","Application No.");
                IF JobApplications.FINDFIRST THEN BEGIN
                 // "Candidate No.":=JobApplications."Candidate No.";
                  "First Name":=JobApplications."First Name";
                  "Middle Name":=JobApplications."Middle Name";
                  "Last Name":=JobApplications."Last Name";
                  "Phone No.":=JobApplications."Cell Phone Number";
                  Email:=JobApplications."E-Mail";
                  "Mobile Phone No.":=JobApplications."Cell Phone Number";
                  "Birth Date":=JobApplications."Date Of Birth";
                  EVALUATE("ID Number",JobApplications."ID Number");
                  //"Passport No.":=JobApplications."Passport No.";
                  "Ethnic Group":=FORMAT(JobApplications."Ethnic Origin");
                  Nationality:=JobApplications.Citizenship;
                  //"Specialization Area":=JobApplications."Specialization Area";
                  //"Highest Academic Qualification":=JobApplications."Highest Academic Qualification";
                  //"General Work Experience Yrs":=JobApplications."Work Experience (Years)";
                  //"Management Experience Yrs":=JobApplications."Management Experience (Years)";
                  Disabled:=JobApplications.Disabled;
                  "Disability Description":=JobApplications."Disabling Details";
                  //"Disability Cert No.":=JobApplications."Disability Certificate No";
                  "Disability Code":=FORMAT(JobApplications."Disability Grade");
                  //"Highest Academic Pointer":=JobApplications.p
                END
            end;
        }
        field(6;"Candidate No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"First Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Middle Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Last Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Interview Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Interview Start Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Interview End Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(13;"Assigned Panel ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14;"Interview Venue";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(15;"Room No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Candidate Attendance Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Pending Confirmation,Confirmed,Confirmed with Reschedule Request,Cancelled';
            OptionMembers = "Pending Confirmation",Confirmed,"Confirmed with Reschedule Request",Cancelled;
        }
        field(17;"Vacancy ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Candidate Shortlist Voucher";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(19;"Interview Panel Outcome";Option)
        {
            Caption = 'Final Interview Panel Outcome';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,Very Suitable,Suitable,Potentially Suitable,Not Suitable';
            OptionMembers = " ","Very Suitable",Suitable,"Potentially Suitable","Not Suitable";
        }
        field(20;"Interview Panel Score %";Decimal)
        {
            Caption = 'Final Interview Panel Score %';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                InterviewScale.RESET;
                InterviewScale.SETFILTER(From, '<=%1', "Interview Panel Score %");
                InterviewScale.SETFILTER("To", '>=%1', "Interview Panel Score %");
                IF InterviewScale.FINDFIRST THEN BEGIN
                  "Interview Panel Outcome" := InterviewScale.Outcome;
                END ELSE BEGIN
                  "Interview Panel Outcome" := "Interview Panel Outcome"::" "; // Optional: or '' or ERROR()
                END;
            end;
        }
        field(21;"Interview Panel Remarks";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(22;"Unsuccesful Application Reason";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(23;"Phone No.";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(24;"Mobile Phone No.";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(25;Email;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Birth Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(27;Gender;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Female,Male,Other';
            OptionMembers = Female,Male,Other;
        }
        field(28;"ID Number";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(29;"Passport No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(30;"Tax Registration(PIN)";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(31;"Marital Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Single,Married,Widowed,Separated,Divorced';
            OptionMembers = " ",Single,Married,Widowed,Separated,Divorced;
        }
        field(32;Religion;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Christian,Islam,Hindu, Others';
            OptionMembers = " ",Christian,Islam,Hindu," Others";
        }
        field(33;"Ethnic Group";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(34;Nationality;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(35;"Specialization Area";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(36;"Highest Academic Qualification";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(37;"Academic Qualification Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(38;"Highest Academic Pointer";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(39;"General Work Experience Yrs";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(40;"Management Experience Yrs";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(41;"Disability Code";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(42;Disabled;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'No,true';
            OptionMembers = No,Yes;
        }
        field(43;"Disability Description";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(44;"Disability Cert No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(45;Notified;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(46;"Notified On";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(47;"Candidate Ranking";Integer)
        {
            BlankZero = true;
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Document Type","Document No.","Application No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InterviewScale: Record "51523382";

    procedure ShowLineComments()
    var
        PanelistCommentLine: Record "51523377";
        PanelistCommentSheet: Page "51523486";
    begin
        PanelistCommentLine.RESET;
        PanelistCommentLine.SETRANGE("Document Type","Document Type");
        PanelistCommentLine.SETRANGE("Document No.","Document No.");
        PanelistCommentLine.SETRANGE("Application No.","Application No.");
        //CRegCommentLine.SETRANGE("Line No.","Line No.");
        PanelistCommentSheet.SETTABLEVIEW(PanelistCommentLine);
        PanelistCommentSheet.RUNMODAL;
    end;
}

