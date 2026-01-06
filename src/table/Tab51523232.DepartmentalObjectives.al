
table 51523232 "Departmental Objectives"
{

    fields
    {
        field(1;Period;Code[20])
        {
            NotBlank = true;
            TableRelation = "Appraisal Periods".Period;
        }
        field(2;"Deparmtent Code";Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
                
                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;*/

            end;
        }
        field(3;Objective;Text[200])
        {
        }
        field(4;Weight;Decimal)
        {
        }
        field(5;"Department Manager";Code[10])
        {
            TableRelation = "User Setup";
        }
        field(6;Date;Date)
        {
        }
    }

    keys
    {
        key(Key1;Period,"Deparmtent Code",Objective)
        {
        }
    }

    fieldgroups
    {
    }
}

