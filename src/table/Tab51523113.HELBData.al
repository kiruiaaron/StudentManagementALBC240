
    
table 51523113 "HELB Data"
{

    fields
    {
        field(1;"Code";Code[20])
        {
        }
        field(2;Date;Date)
        {
            Editable = false;
        }
        field(3;"User ID";Code[20])
        {
            Editable = false;
        }
        field(4;Status;Option)
        {
            OptionCaption = ',Open,Approved,Canceled';
            OptionMembers = ,Open,Approved,Canceled;
        }
        field(5;Posted;Boolean)
        {
            Editable = false;
        }
        field(6;Description;Text[30])
        {
        }
        field(7;"Total Amount";Decimal)
        {
            CalcFormula = Sum("HELB Data Lines".Amount WHERE (Code=FIELD(Code)));
            FieldClass = FlowField;
        }
        field(8;"Posted Date";Date)
        {
            Editable = false;
        }
        field(9;"Posted Time";Time)
        {
            Editable = false;
        }
        field(10;"Posted By";Code[30])
        {
            Editable = false;
        }
        field(11;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(12;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(13;"Department Code";Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }

    // trigger OnDelete()
    // begin
    //     IF Posted THEN
    //     ERROR('A posted batch can NOT be Deleted')
    // end;//TODO

    // trigger OnInsert()
    // begin
    //     Date:=WORKDATE;
    //     "User ID":=USERID;
    // end;//TODO

    // trigger OnModify()
    // begin
    //     IF Posted THEN
    //     ERROR('A posted batch can NOT be Modified');
    // end;//TODO

    // trigger OnRename()
    // begin
    //     IF Posted THEN
    //     ERROR('A posted batch can NOT be Renamed');
    // end;//TODO
}

