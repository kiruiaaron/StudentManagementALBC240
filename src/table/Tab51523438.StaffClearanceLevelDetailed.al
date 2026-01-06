table 51523438 "Staff Clearance Level-Detailed"
{

    fields
    {
        field(1;"Clearance No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3;Department;Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,HR,Finance,My Supervisor,Library,ICT,Staff Welfare,Sacco,Internal Audit,Legal,Security,Supply Chain';
            OptionMembers = " ",HR,Finance,"My Supervisor",Library,ICT,"Staff Welfare",Sacco,"Internal Audit",Legal,Security,"Supply Chain";
        }
        field(4;Activity;Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5;Status;Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,Pending,Cleared';
            OptionMembers = " ",Pending,Cleared;
        }
        field(6;Comment;Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Clearance No.","Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

