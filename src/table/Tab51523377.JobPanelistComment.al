table 51523377 "Job Panelist Comment"
{
    DrillDownPageID = 51523486;
    LookupPageID = 51523486;

    fields
    {
        field(1;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Candidate Shortlisting,Interview Invitation,Consolidated Interview Report';
            OptionMembers = "Candidate Shortlisting","Interview Invitation","Consolidated Interview Report";
        }
        field(2;"Document No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Application No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Member No.";Code[20])
        {
            DataClassification = ToBeClassified;
            NotBlank = false;
        }
        field(5;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6;Comment;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7;Date;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8;"User ID";Code[70])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Document Type","Document No.","Application No.","Member No.","Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Date:=TODAY;
        "User ID":=USERID;
    end;
}

