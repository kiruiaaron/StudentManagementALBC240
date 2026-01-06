

table 51523278 "Development Plan"
{

    fields
    {
        field(1;"Employee No";Code[20])
        {
        }
        field(2;"Appraisal Type";Code[20])
        {
        }
        field(3;"Appraisal Period";Code[20])
        {
        }
        field(4;"Performance Gaps_Strength";Text[120])
        {
            NotBlank = true;
            TableRelation = "Job Responsiblities".Responsibility WHERE ("Job ID"=FIELD("Job ID"));
        }
        field(5;"No.";Code[20])
        {
            NotBlank = true;
        }
        field(6;"Personal Action Planned";Text[250])
        {
        }
        field(7;Timeline;Text[100])
        {
        }
        field(8;Weighting;Integer)
        {
        }
        field(9;"Results Achieved Comments";Text[250])
        {
        }
        field(10;"Score/Points";Decimal)
        {
        }
        field(11;"Job ID";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Employee No","Appraisal Type","Appraisal Period","Performance Gaps_Strength","No.","Job ID")
        {
        }
    }

    fieldgroups
    {
    }
}

