table 51523326 "Bank Integration Receipt"
{
    Permissions = TableData 21=rm;

    fields
    {
        field(1;TransactionReferenceCode;Code[50])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Posted THEN
                  ERROR('Data can not be modified');
            end;
        }
        field(2;TransactionDate;DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(3;DocumentReferenceNumber;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4;TotalAmount;Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5;Currency;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6;BankCode;Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7;PaymentDate;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8;PaymentReferenceCode;Code[70])
        {
            DataClassification = ToBeClassified;
        }
        field(9;PaymentCode;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10;PaymentMode;Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(11;PaymentAmount;Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12;AdditionalInfo;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(13;AccountNumber;Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Cust.GET(AccountNumber) THEN BEGIN
                AccountName := PADSTR(Cust.Name,25);
                END;
            end;
        }
        field(14;AccountName;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15;InstitutionCode;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(16;InstitutionName;Text[70])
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
            DataClassification = ToBeClassified;
        }
        field(24;Scheduled;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25;"Receipt Manually Created";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(26;Uploaded;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27;Narration;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(28;TillNumber;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(29;Balance;Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(30;RequestID;Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(31;CustomerMobileNumber;Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(32;CreationDate;Date)
        {
            DataClassification = ToBeClassified;
        }
        field(33;CreationTime;Time)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;TransactionReferenceCode)
        {
        }
        key(Key2;TransactionDate)
        {
        }
        key(Key3;PaymentDate)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        //TransactionDate:=CURRENTDATETIME;
        IF Posted THEN
          ERROR('Data can not be modified');
        CreationDate:=TODAY;
        CreationTime:=TIME;
    end;

    var
        Cust: Record Customer;
}

