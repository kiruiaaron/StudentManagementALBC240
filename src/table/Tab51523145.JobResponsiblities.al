

table 51523145 "Job Responsiblities"
{
    DrillDownPageID = 51523180;
    LookupPageID = 51523180;

    fields
    {
        field(1;"Job ID";Code[20])
        {
            NotBlank = true;
            TableRelation = "Company jobs"."Job ID";
        }
        field(2;Responsibility;Text[120])
        {
            NotBlank = true;
        }
        field(3;Remarks;Text[250])
        {
        }
        field(9;Grade;Code[10])
        {
            TableRelation = Grades;
        }
    }

    keys
    {
        key(Key1;"Job ID",Responsibility)
        {
        }
    }

    fieldgroups
    {
    }
}

