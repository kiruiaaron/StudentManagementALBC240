
    
table 51523299 MPESA
{
    Permissions = TableData 21=rm;

    fields
    {
        field(1;TransID;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2;TransactionType;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3;MPESA_ID;Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4;TransTime;Time)
        {
            DataClassification = ToBeClassified;
        }
        field(5;TransDate;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6;TransAmount;Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7;BusinessShortCode;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(11;StudentNo;Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12;MSISDN;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13;FirstName;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14;MiddleName;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15;LastName;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(16;MessageArrivalTime;DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(17;PostedDate;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18;PostedBy;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(19;Posted;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(20;PostedManually;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22;UpdatedDate;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(23;Select;Boolean)
        {
        }
        field(24;Scheduled;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25;"Receipt Manually Created";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;TransID)
        {
        }
        key(Key2;TransDate)
        {
        }
    }

    fieldgroups
    {
    }
}

