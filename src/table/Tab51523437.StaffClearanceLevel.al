table 51523437 "Staff Clearance Level"
{

    fields
    {
        field(1;Department;Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,HR,Finance,My Supervisor,Library,ICT,Staff Welfare,Sacco,Internal Audit,Legal,Security,Supply Chain';
            OptionMembers = " ",HR,Finance,"My Supervisor",Library,ICT,"Staff Welfare",Sacco,"Internal Audit",Legal,Security,"Supply Chain";
        }
        field(2;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3;Activity;Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;Department,"Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

