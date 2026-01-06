

table 51523234 "Appraisal Qualitative Lines"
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
        field(4; "Qualitative Goal"; Code[20])
        {
            TableRelation = "Qualitative Goals Setup".Code WHERE(Period = FIELD("Appraisal Period"),
                                                                  "Deparmtent Code" = FIELD("Global Dimension 2 Code"),
                                                                  "Heading Type" = FILTER(Posting));

            trigger OnValidate()
            begin
                QualitativeGoals.RESET;
                QualitativeGoals.SETRANGE(Period, "Appraisal Period");
                QualitativeGoals.SETRANGE("Deparmtent Code", "Global Dimension 2 Code");
                QualitativeGoals.SETRANGE(Code, "Qualitative Goal");
                IF QualitativeGoals.FIND('-') THEN
                    Description := QualitativeGoals.Description;
            end;
        }
        field(9; "Review Comments/ Achievements"; Text[250])
        {
        }
        field(12; "Appraisal Type"; Code[20])
        {
        }
        field(13; "Appraiser's Comments"; Text[250])
        {
        }
        field(14; "Appraisee's comments"; Text[250])
        {
        }
        field(15; Description; Text[100])
        {
        }
        field(16; "Appraisal Heading Type"; Option)
        {
            OptionCaption = ' ,Performance Goals,Professional Goals,Qualitative Goals';
            OptionMembers = " ","Performance Goals","Professional Goals","Qualitative Goals";
        }
        field(17; "Appraisal Header"; Text[50])
        {
            TableRelation = "Appraisal Format Header";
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
        field(28; "Self Rating(%)"; Decimal)
        {
        }
        field(29; "Supervisor Rating(%)"; Decimal)
        {

            trigger OnValidate()
            begin
                AverageRating := 0;

                Appraisalines.RESET;
                Appraisalines.SETRANGE(Appraisalines."Appraisal No", "Appraisal No");
                Appraisalines.SETRANGE(Appraisalines."Appraisal Period", "Appraisal Period");
                Appraisalines.SETRANGE(Appraisalines."Appraisal Heading Type", "Appraisal Heading Type");
                IF Appraisalines.FIND('-') THEN BEGIN
                    REPEAT
                        AverageRating := AverageRating + Appraisalines."Supervisor Rating(%)";
                    UNTIL Appraisalines.NEXT = 0;
                END;

                IF "Supervisor Rating(%)" <> xRec."Supervisor Rating(%)" THEN
                    IF (AverageRating + "Supervisor Rating(%)") > 100 THEN;
                ERROR('The total supervisor rating (%) cannot be more than 100%');
                //, (AverageRating + "Supervisor Rating(%)"));
            end;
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

    trigger OnInsert()
    begin
        IF EmpAppraisal.GET("Appraisal No") THEN BEGIN
            "Appraisal Period" := EmpAppraisal."Appraisal Period";
            "Global Dimension 2 Code" := EmpAppraisal."Department Code";
        END;
    end;

    var
        Appraisalines: Record 51523234;
        TotalWeightings: Decimal;
        EmpAppraisal: Record "Employee Appraisal";
        QualitativeGoals: Record "Qualitative Goals Setup";
        AverageRating: Decimal;
}

