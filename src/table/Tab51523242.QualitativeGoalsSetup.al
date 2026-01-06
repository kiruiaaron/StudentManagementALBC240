
table 51523242 "Qualitative Goals Setup"
{
    DrillDownPageID = 51523395;
    LookupPageID = 51523395;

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
        field(3;Description;Text[200])
        {
        }
        field(4;"Code";Code[10])
        {
        }
        field(5;"Department Manager";Code[10])
        {
            TableRelation = "User Setup";
        }
        field(6;Date;Date)
        {
        }
        field(7;Indentation;Integer)
        {
            Caption = 'Indentation';
            MinValue = 0;
        }
        field(8;"Heading Type";Option)
        {
            Caption = 'Heading Type';
            OptionCaption = 'Posting,Heading,Total,Begin-Total,End-Total';
            OptionMembers = Posting,Heading,Total,"Begin-Total","End-Total";

            trigger OnValidate()
            var
                GLEntry: Record 17;
                GLBudgetEntry: Record 96;
            begin
            end;
        }
        field(9;Totaling;Text[250])
        {
            Caption = 'Totaling';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1;Period,"Deparmtent Code","Code")
        {
        }
    }

    fieldgroups
    {
    }
}

