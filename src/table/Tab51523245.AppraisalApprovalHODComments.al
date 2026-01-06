

table 51523245 "Appraisal Approval HODComments"
{

    fields
    {
        field(1; "Appraisal No"; Code[20])
        {
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; "Appraisal Period"; Code[20])
        {
        }
        field(9; Remarks; Text[250])
        {
        }
        field(13; "Personal Action Plan"; Text[150])
        {
        }
        field(14; Timeline; Text[150])
        {
        }
        field(15; Description; Text[80])
        {
        }
        field(16; "Appraisal Heading Type"; Option)
        {
            OptionCaption = ' ,Professional,Research,Extramural';
            OptionMembers = " ",Professional,Research,Extramural;
        }
        field(18; Bold; Boolean)
        {
        }
        field(19; "Employee No"; Code[20])
        {
            TableRelation = Employee;
        }
        field(21; Dropped; Boolean)
        {
        }
        field(24; Approved; Boolean)
        {
        }
        field(26; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Department';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");
                
                f IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;
                
                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */

            end;
        }
        field(27; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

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
        field(28; UserID; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(29; Comments; Text[250])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UserID := UserID;
            end;
        }
        field(30; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Appraisal No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Appraisalines: Record "Appraisal Perf and Prof Lines";
        TotalWeightings: Decimal;
}

