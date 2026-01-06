
table 51523212 "Vendor Selection"
{
    DrillDownPageID = 51523244;
    LookupPageID = 51523244;

    fields
    {
        field(1; RFQ; Code[50])
        {
            TableRelation = "RFQ Header"."No.";
        }
        field(2; "Vendor No"; Code[30])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                IF "Quote No" <> '' THEN ERROR('You cannot modify this Record since a request for quote for this vendor has been created');

                Vendor.GET("Vendor No");
                "Vendor Name" := Vendor.Name;
            end;
        }
        field(3; "Vendor Name"; Text[100])
        {
            Editable = false;
        }
        field(4; "Quote No"; Code[40])
        {
            TableRelation = "Purchase Header";
        }
        field(5; "Order No"; Code[40])
        {
        }
        field(6; Email; Text[50])
        {
        }
    }

    keys
    {
        key(Key1; RFQ, "Vendor No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RFQ, "Vendor No", "Vendor Name")
        {
        }
    }

    trigger OnDelete()
    begin

        IF "Quote No" <> '' THEN ERROR('You cannot delete this Record since a request for quote for this vendor has been created');
    end;

    var
        Vendor: Record 23;
}

