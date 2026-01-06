

table 51523252 "Procurement Request Lines"
{

    fields
    {
        field(1;"Requisition No";Code[50])
        {
            TableRelation = "Procurement Request";

            trigger OnValidate()
            begin
                
                /*IF ReqHeader.GET("Requisition No") THEN
                BEGIN
                 "Procurement Plan":=ReqHeader."Procurement Plan";
                 "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
                
                END;*/

            end;
        }
        field(2;"Line No";Integer)
        {

            trigger OnValidate()
            begin
                /*IF ReqHeader.GET("Requisition No") THEN
                BEGIN
                 "Procurement Plan":=ReqHeader."Procurement Plan";
                 "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
                
                END;*/

            end;
        }
        field(3;Type;Option)
        {
            OptionCaption = ' ,Non Stock Item,Item,G/L Account,Fixed Asset';
            OptionMembers = " ","Non Stock Item",Item,"G/L Account","Fixed Asset";
        }
        field(4;No;Code[10])
        {
            TableRelation = IF (Type=CONST("Non Stock Item")) "G/L Account"
                            ELSE IF (Type=CONST(Item)) Item
                            ELSE IF (Type=CONST("Fixed Asset")) "Fixed Asset";
        }
        field(5;Description;Text[250])
        {
        }
        field(6;Quantity;Decimal)
        {
        }
        field(7;"Unit of Measure";Code[10])
        {
            TableRelation = "Unit of Measure";
        }
        field(8;"Unit Price";Decimal)
        {

            trigger OnValidate()
            begin

                  Amount:=Quantity*"Unit Price";
            end;
        }
        field(9;Amount;Decimal)
        {
        }
        field(10;"Procurement Plan";Code[10])
        {
            TableRelation = "G/L Budget Name";
        }
        field(11;"Procurement Plan Item";Code[10])
        {

            trigger OnValidate()
            begin
                /* IF ProcurementPlan.GET("Procurement Plan","Global Dimension 1 Code","Procurement Plan Item") THEN
                 BEGIN
                 IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN
                 BEGIN
                  Type:=Type::Item;
                 END;
                 {
                 IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN
                 BEGIN
                  Type:=Type::"Fixed Asset";
                 END;
                  }
                 IF ProcurementPlan."Procurement Type"<>ProcurementPlan."Procurement Type"::Goods THEN
                 BEGIN
                  Type:=Type::"Non Stock Item";
                  No:=ProcurementPlan."Source of Funds";
                 END;
                  "Budget Line":=ProcurementPlan."Source of Funds";
                   Description:=ProcurementPlan."Item Description";
                 END;
                 */

            end;
        }
        field(12;"Budget Line";Code[10])
        {
        }
        field(13;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Department';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
                
                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;
                
                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */

            end;
        }
        field(14;"Amount LCY";Decimal)
        {
        }
        field(15;Select;Boolean)
        {
        }
        field(16;"Request Generated";Boolean)
        {
        }
        field(17;"Supplier Category";Code[20])
        {
        }
        field(18;"Vendor No";Code[30])
        {
        }
        field(19;Ordered;Boolean)
        {
            Editable = false;
        }
        field(20;"Order Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Requisition No","Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        /*IF ReqHeader.GET("Requisition No") THEN
        BEGIN
         "Procurement Plan":=ReqHeader."Procurement Plan";
         "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
        
        END;*///JK

    end;

    trigger OnModify()
    begin
        IF Ordered THEN
        ERROR('You can not modify an item that has been ordered');
    end;
}

