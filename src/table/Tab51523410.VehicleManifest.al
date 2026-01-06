table 51523410 "Vehicle Manifest"
{

    fields
    {
        field(1;No;Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2;Name;Text[30])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(3;Department;Text[30])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(4;PhoneNo;Integer)
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(5;Email;Text[30])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(6;Gender;Text[30])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(7;Campus;Code[10])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
        }
        field(8;ReceiptNo;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9;FleetNo;Code[20])
        {
            DataClassification = ToBeClassified;
            Enabled = true;
            TableRelation = "Fleet Booking"."Request No" WHERE ("Booking Status"=CONST(New));
        }
        field(10;SNo;Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;No)
        {
        }
    }

    fieldgroups
    {
    }
}

