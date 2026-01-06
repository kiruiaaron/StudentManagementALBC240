
    
table 51523179 "Store Requisition Lines"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            Description = 'Stores the reference to the requisition header in the database';
        }
        field(2;Type;Option)
        {
            Description = 'Stores the type of item being requisitioned can be Item, GL Account or Fixed Asset';
            OptionMembers = Item;
        }
        field(3;"Type No.";Code[20])
        {
            Description = 'Stores the reference code the item being requisitioned for.';
            TableRelation = Item."No.";

            trigger OnValidate()
            begin
                IF HeadRec.GET("No.") THEN BEGIN
                "Department Code":=HeadRec.Department;
                "Stations Code":=HeadRec.Campus;
                "Units per Unit of Measure":=1;

                END;
            end;
        }
        field(4;Description;Text[50])
        {
            Description = 'Stores the description of the item being requisitioned for';
        }
        field(5;Purpose;Text[50])
        {
            Description = 'Stores the purpose of the requisition for the item in the database';
        }
        field(6;Qty;Decimal)
        {
            Description = 'Stores the quantity being requisitioned for in the database';
            MinValue = 0;

            trigger OnValidate()
            begin
                IF Qty> "Item Balance" THEN ERROR('Quantity Requested cannot be greater than item Balance');
            end;
        }
        field(7;"Unit of Measure";Code[10])
        {
            Description = 'Stores the reference code of the unit of measure in the database';
            TableRelation = "Item Unit of Measure".Code WHERE ("Item No."=FIELD("Type No."));
        }
        field(8;"Units per Unit of Measure";Decimal)
        {
            Description = 'Stores the number of units in the unit of measure for the item in the database';
        }
        field(9;"Unit Direct Cost";Decimal)
        {
            Description = 'Stores the unit direct cost of the item in the database';
        }
        field(10;"Total Units Due";Decimal)
        {
            Description = 'Stores the total units due in the requisition';
        }
        field(11;"Total Cost";Decimal)
        {
            Description = 'Stores the total cost expected in the database i.e. Unit Direct Cost * Total Units Due';
        }
        field(12;"Total Units Issued";Decimal)
        {
            Description = 'Stores the total units issued to date for the item in the database';
        }
        field(13;"Action";Option)
        {
            Description = 'Stores the action tied to the item in the database';
            OptionMembers = Issue,"Issue & Raise Procurement Requisition","Raise Procurement Requisition";
        }
        field(14;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(15;"Location Code";Code[30])
        {
            TableRelation = Location;
        }
        field(16;"Item Balance";Decimal)
        {
        }
        field(17;"Department Code";Code[20])
        {
            Description = 'Stores the reference of the department that the requisition was raised forS';
            NotBlank = true;
           //todo TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DIRECTORATE));
        }
        field(18;"Stations Code";Code[20])
        {
            NotBlank = true;
          //todo  TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(STATIONS));
        }
        field(19;"Qty to Issue";Decimal)
        {
            MinValue = 0;

            trigger OnValidate()
            begin
                IF "Qty to Issue">Qty THEN
                  ERROR('You cannot issue more than Quantity requested');
            end;
        }
        field(20;"Issue Remarks";Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"No.","Line No.")
        {
            SumIndexFields = "Total Units Due","Total Units Issued";
        }
    }

    fieldgroups
    {
    }

    var
        HeadRec: Record "Store Requisition";
}

