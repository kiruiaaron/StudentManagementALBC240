
table 51523187 "HELB Data Lines"
{

    fields
    {
        field(1; "Code"; Code[30])
        {
            TableRelation = "HELB Data";
        }
        field(2; "Line No"; Integer)
        {
        }
        field(3; "ID No"; Code[30])
        {

            trigger OnValidate()
            begin
                Cust.RESET;
               //todo Cust.SETFILTER("ID No", '<>%1', '');
               //todo Cust.SETRANGE("ID No", "ID No");
                IF Cust.FIND('-') THEN BEGIN
                    "Account No" := Cust."No.";
                    "Global Dimension 1 Code" := Cust."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Cust."Global Dimension 2 Code";
                    //"Department Code":=;
                END;
            end;
        }
        field(4; "Candidate Name"; Text[50])
        {
        }
        field(5; Amount; Decimal)
        {
        }
        field(6; "Account No"; Code[30])
        {
            TableRelation = Customer;

            trigger OnValidate()
            begin
                IF Cust.GET("Account No") THEN
                    "Student Name" := Cust.Name;
            end;
        }
        field(7; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(9; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(10; "Student Name"; Text[70])
        {
        }
    }

    keys
    {
        key(Key1; "Code", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        HelbHeader.RESET;
        HelbHeader.SETRANGE(Code, Code);
        IF HelbHeader.FIND('-') THEN BEGIN
            IF HelbHeader.Posted THEN
                ERROR('A posted batch line can NOT be Deleted');
        END;
    end;

    trigger OnModify()
    begin
        HelbHeader.RESET;
        HelbHeader.SETRANGE(Code, Code);
        IF HelbHeader.FIND('-') THEN BEGIN
            IF HelbHeader.Posted THEN
                ERROR('A posted batch line can NOT be Modified');
        END;
    end;

    trigger OnRename()
    begin
        HelbHeader.RESET;
        HelbHeader.SETRANGE(Code, Code);
        IF HelbHeader.FIND('-') THEN BEGIN
            IF HelbHeader.Posted THEN
                ERROR('A posted batch line can NOT be Renamed');
        END;
    end;

    var
        Cust: Record Customer;
        HelbHeader: Record 51523113;
}

