table 51523097 "Application Setup"
{

    fields
    {
        field(1;"Primary Key";Code[20])
        {
            Description = 'Stores the constant key of the table';
        }
        field(2;"Application Form Nos.";Code[20])
        {
            Description = 'Stores the reference to the numbering system of the application form numbers in the database';
            TableRelation = "No. Series".Code;
        }
        field(3;"Summary Application Nos.";Code[20])
        {
            Description = 'Stores the reference to the numbering system of the batch numbers in the database';
            TableRelation = "No. Series".Code;
        }
        field(4;"Interview Oral Pass Mark";Decimal)
        {
        }
        field(5;"Interview Written Pass Mark";Decimal)
        {
        }
        field(6;"Current Academic Year";Code[20])
        {
            TableRelation = "Academic Year".Code;
        }
        field(7;"Minimum Entry Age";Integer)
        {
        }
        field(8;"Maximum Entry Age";Integer)
        {
        }
        field(9;"Default Intake";Code[20])
        {
            TableRelation = Intake.Code;
        }
        field(10;"Default Govt Payment";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payment By";
        }
        field(11;"Portal Nos.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(12;"Current Semester";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester WHERE ("Current Semester"=FILTER(true));
        }
        field(13;"Previous Semester";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Semester WHERE ("Current Semester"=FILTER(false));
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

