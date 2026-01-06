

table 51523228 "Applicant Experience"
{

    fields
    {
        field(1;"Applicant No.";Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = Applicants."No.";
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
    }

    keys
    {
        key(Key1;"Applicant No.","Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

