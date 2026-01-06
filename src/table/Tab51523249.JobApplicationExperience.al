table 51523249 "Job Application Experience"
{

    fields
    {
        field(1;"Application No.";Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
        }
        field(2;"Line No.";Integer)
        {
            Caption = 'Line No.';
        }
        field(3;"From Date";Date)
        {
            Caption = 'From Date';
        }
        field(4;"To Date";Date)
        {
            Caption = 'To Date';
        }
        field(5;Position;Text[200])
        {
            Caption = 'Description';
        }
        field(6;Responsibility;Text[250])
        {
        }
        field(7;"Institution/Company";Text[200])
        {
            Caption = 'Institution/Company';
        }
        field(8;"Position Code";Code[50])
        {
        }
        field(9;"Experience No";Integer)
        {
            AutoIncrement = true;
        }
        field(10;Salary;Decimal)
        {
        }
        field(11;"Is Current Employer";Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"Application No.","Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

