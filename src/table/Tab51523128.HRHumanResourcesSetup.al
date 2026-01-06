
    
table 51523128 "HR Human Resources Setup"
{

    fields
    {
        field(1;"Primary Key";Code[10])
        {
        }
        field(2;"Employee Nos.";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(3;"Applicants Nos.";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(4;"Leave Application Nos.";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(5;"Recruitment Needs Nos.";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(6;"Disciplinary Cases Nos.";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(7;"Casual Staff No";Code[30])
        {
            TableRelation = "No. Series".Code;
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
        }
    }

    fieldgroups
    {
    }
}

