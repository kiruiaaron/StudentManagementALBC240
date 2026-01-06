table 51523373 "Candidate Shortlist Matrix"
{

    fields
    {
        field(1;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Shortlisting,Interview Invitation,Interview';
            OptionMembers = Shortlisting,"Interview Invitation",Interview;
        }
        field(2;"Document No";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Vacancy ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Application No.";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Job Applications";

            trigger OnValidate()
            begin
                /*JobApplications.RESET;
                JobApplications.SETRANGE("Application No.","Application No.");
                IF JobApplications.FINDFIRST THEN BEGIN
                  "Candidate No":=JobApplications."Candidate No.";
                  "First Name":=JobApplications."First Name";
                  "Middle Name":=JobApplications."Middle Name";
                  "Last Name":=JobApplications."Last Name";
                  "Vacancy ID":=JobApplications."Vacancy Id";
                  "Employee No.":=JobApplications."Employee No.";
                  "Phone No.":=JobApplications."Phone No.";
                  "Mobile Phone No.":=JobApplications."Mobile Phone No.";
                  Email:=JobApplications."E-Mail";
                  "Birth Date":=JobApplications."Birth Date";
                  Gender:=JobApplications.Gender;
                  "ID Number":=JobApplications."ID Number";
                  "Passport No.":=JobApplications."Passport No.";
                  "Tax Registration No.":=JobApplications."PIN Registration";
                  "Marital Status":=JobApplications."Marital Status";
                  "Ethnic Group":=JobApplications."Ethnic Group";
                  Nationality:=JobApplications.Nationality;
                  "Highest Academic Qualification":=JobApplications."Highest Academic Qualification";
                  VALIDATE("Highest Academic Qualification");
                  "Work Experience (Years)":=JobApplications."Work Experience (Years)";
                  "Management Experience (Years)":=JobApplications."Management Experience (Years)";
                  Religion:=JobApplications.Religion;
                  Disabled:=JobApplications.Disabled;
                  "Disability Code":=JobApplications."Disability Code";
                  "Disability Description":=JobApplications."Disability Description";
                  "Disability Certificate No":=JobApplications."Disability Certificate No";
                 END
                 */

            end;
        }
        field(5;"Candidate No";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6;"First Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Middle Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Last Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Complete Doc Submitted";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Shortlisting Outcome";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Recommended,Not Recommended';
            OptionMembers = " ",Recommended,"Not Recommended";
        }
        field(11;"Committee Remarks";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Unsuccessful App Reason Code";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13;"Ability Test Report ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14;"Phone Interview Report ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15;"Ability Test Pass Score %";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Phone Interview Outcome";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(17;"Employee No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Phone No.";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(19;"Mobile Phone No.";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(20;Email;Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Birth Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22;Gender;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Male,Female,Other';
            OptionMembers = " ",Male,Female,Other;
        }
        field(23;"ID Number";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(24;"Passport No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25;"Tax Registration No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Marital Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Single,Married,Widowed,Separated,Divorced';
            OptionMembers = " ",Single,Married,Widowed,Separated,Divorced;
        }
        field(27;"Ethnic Group";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28;Nationality;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(29;"Specialization Area";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(30;"Highest Academic Qualification";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(31;"Qualification Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(32;"Work Experience (Years)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(33;"Management Experience (Years)";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(34;"Disability Code";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(35;Disabled;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'No,true';
            OptionMembers = No,Yes;
        }
        field(36;"Disability Description";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(37;"Disability Certificate No";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(38;Notified;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(39;"Notified On";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(40;Religion;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Christian,Islam,Hindu, Others';
            OptionMembers = " ",Christian,Islam,Hindu," Others";
        }
        field(41;"Highest Academic Hierarchy Poi";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Document Type","Document No","Vacancy ID","Application No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        JobApplications: Record "HR Job Applications";

    procedure ShowLineComments()
    var
        PanelistCommentLine: Record "51523377";
        PanelistCommentSheet: Page "51523486";
    begin
        PanelistCommentLine.RESET;
        PanelistCommentLine.SETRANGE("Document Type","Document Type");
        PanelistCommentLine.SETRANGE("Document No.","Document No");
        PanelistCommentLine.SETRANGE("Application No.","Application No.");
        //CRegCommentLine.SETRANGE("Line No.","Line No.");
        PanelistCommentSheet.SETTABLEVIEW(PanelistCommentLine);
        PanelistCommentSheet.RUNMODAL;
    end;
}

