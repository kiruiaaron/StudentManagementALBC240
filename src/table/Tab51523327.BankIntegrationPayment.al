table 51523327 "Bank Integration Payment"
{

    fields
    {
        field(1;"PV No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Transaction Type Code";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(3;"Debit Account No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Value Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Payment Amount";Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6;"Transaction Currency";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Beneficiary Bank Code_Swift";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Benefeciary Account No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Beneficiary Name";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Beneficiay Addr. Line 1";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"Beneficiay Addr. Line 2";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Beneficiay Addr. Line 3";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(13;"Purpose Code";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14;"Purpose of Payment";Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(15;"Customer Reference No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Charge Type";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Charge Account No";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Payment Type";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(19;"Deal Rate";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(20;"Deal Reference No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(21;"Deal Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22;"Branch Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(23;"Mobile Wallet";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(24;"Service Provider";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25;"Bene Mobile No";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Sent to Host2Host";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27;BatchNo;Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(28;"Created Date";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(29;"Created By";Code[70])
        {
            DataClassification = ToBeClassified;
        }
        field(30;"Dealer Name";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(31;"Payment Serial Number";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(32;"Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"PV No.",BatchNo)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created Date":=CURRENTDATETIME;
        "Created By":=USERID;
    end;
}

