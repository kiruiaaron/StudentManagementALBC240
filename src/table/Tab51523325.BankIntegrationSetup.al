
    
table 51523325 "Bank Integration Setup"
{

    fields
    {
        field(1;BankCode;Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2;"Bank Name";Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(3;Active;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4;"Created By";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5;"Created Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6;ConnectionID;Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7;ConnectionPassword;Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8;FilePath;Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"CIF No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Template Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(11;"GCIF_Corporate ID";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(12;"Corporate Initials";Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13;"Journal Template";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(14;"Batch Name";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name WHERE ("Journal Template Name"=FIELD("Journal Template"));
        }
        field(15;"Institution Code";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Batch No. Series";Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1;BankCode)
        {
        }
    }

    fieldgroups
    {
    }
}

