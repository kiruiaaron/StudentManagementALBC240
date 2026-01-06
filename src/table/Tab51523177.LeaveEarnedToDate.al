
    
table 51523177 "Leave Earned To Date"
{

    fields
    {
        field(1;"Start Date";Date)
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payroll Period"."Starting Date";
        }
        field(2;"Employee No.";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee";
        }
        field(3;"Leave Type";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Leave Types";
        }
        field(4;"Date Earned";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Maturity Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6;"Processed By";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Days Earned";Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Start Date","Employee No.","Leave Type")
        {
        }
    }

    fieldgroups
    {
    }
}

