
    
table 51523310 "Departmental Key Perform Ind"
{
    DrillDownPageID = 51523579;
    LookupPageID = 51523579;

    fields
    {
        field(1;"Appraisal No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Line No";Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4;"Department Goal";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Key Performance Indicator";Text[200])
        {
        }
        field(6;Weight;Decimal)
        {
        }
        field(7;"Unit of Measure";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Performance UOM";
        }
        field(8;Target;Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'a';
            TableRelation = "Performance Targets";
        }
        field(9;Date;Date)
        {
        }
        field(10;"Department Code";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code;
        }
        field(11;"Appraisal Type";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Appraisal Types".Code;
        }
        field(12;"Appraisal Period";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Appraisal Periods".Period;
        }
        field(13;"Target for Period";Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'b';
        }
        field(14;"Period Performance";Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'c';
        }
        field(15;"YTD Target";Decimal)
        {
            Description = 'd';
            FieldClass = Normal;
        }
        field(16;"Cummulative Perfomance";Decimal)
        {
            Description = 'e';
            FieldClass = Normal;
        }
        field(17;"Quarter Variance";Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Quarter Variance 00';
        }
        field(18;"YTD Variance";Decimal)
        {
            Description = 'YTD Variance 00';
            FieldClass = Normal;
        }
        field(19;"Performance Score";Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Performance Score ) x0';
        }
        field(20;"Weighted Score";Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Wieghted Score (e) = bxd';
        }
        field(21;"Evidence/MOV";Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Evidence/ MOV';
        }
    }

    keys
    {
        key(Key1;"Appraisal No","Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

