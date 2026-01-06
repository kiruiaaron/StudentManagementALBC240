

table 51523313 "Initiative and Responsible"
{
    DrillDownPageID = 51523586;
    LookupPageID = 51523586;

    fields
    {
        field(1; "Key Department Goal"; Code[30])
        {
            Caption = 'Key Department Goal';
            TableRelation = "Departmental Key Perform Ind"."Line No";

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
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; Initiative; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Responsible; Code[30])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(5; FromSameDepartment; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Departmental Comments"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Initiative Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected,Cancelled,Monitoring';
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Cancelled,Monitoring;
        }
        field(8; "Appraisal No."; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                DptKeyPerfInd.RESET;
                DptKeyPerfInd.SETRANGE("Appraisal No", "Appraisal No.");
                DptKeyPerfInd.SETRANGE(DptKeyPerfInd."Department Goal", Initiative);
                IF DptKeyPerfInd.FINDFIRST THEN BEGIN
                    Target := DptKeyPerfInd.Target;

                    IF PeriodTarget.GET(Target) THEN BEGIN
                        IF PeriodTarget."No." > 0 THEN BEGIN
                            "Target for Period" := ROUND((100 / PeriodTarget."No."), 0.01);

                            IF "YTD Target" = 0 THEN
                                "YTD Target" := ROUND((100 / PeriodTarget."No."), 0.01)
                            ELSE
                                "YTD Target" := "YTD Target" + "Target for Period";
                        END;
                    END;
                END;
            end;
        }
        field(9; "Deparment Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Target for Period"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'b';

            trigger OnValidate()
            begin
                IF "Period Performance" <> 0 THEN
                    "Quarter Variance" := ("Target for Period" - "Period Performance") / "Target for Period" * 100;
            end;
        }
        field(14; "Period Performance"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'c';

            trigger OnValidate()
            begin
                IF USERID <> 'KCAU\PORTAL' THEN
                    "Cummulative Perfomance" := "Cummulative Perfomance" + "Period Performance";

                IF "Target for Period" > 0 THEN
                    "Quarter Variance" := ("Target for Period" - "Period Performance") / "Target for Period" * 100;

                IF "YTD Target" > 0 THEN
                    "YTD Variance" := ("YTD Target" - "Cummulative Perfomance") / "YTD Target" * 100;
            end;
        }
        field(15; "YTD Target"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'd';
        }
        field(16; "Cummulative Perfomance"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'e';
        }
        field(17; "Quarter Variance"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Quarter Variance(b-c)/bx100';
        }
        field(18; "YTD Variance"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'YTD Variance(d-e)/dx100';
        }
        field(19; "Performance Score"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Perfomance Score (d) = (c-a)x0';

            trigger OnValidate()
            begin
                "Weighted Score" := Weight * "Performance Score";
            end;
        }
        field(21; "Weighted Score"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Weighted Score (e) = bxd';
        }
        field(22; "Evidence/MOV"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Evidence/MOV';
        }
        field(23; Weight; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Weighted Score" := Weight * "Performance Score";
            end;
        }
        field(24; "Unit of Measure"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(25; Target; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'a';

            trigger OnValidate()
            begin
                //"Performance Score":=("Actual Performance"-"YTD Target")*100;
            end;
        }
        field(26; "Actual Performance"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'c';

            trigger OnValidate()
            begin
                //"Performance Score":=("Actual Performance"-"YTD Target")*100;
            end;
        }
        field(27; "Target Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
        key(Key2; "Appraisal No.")
        {
        }
        key(Key3; "Key Department Goal")
        {
        }
    }

    fieldgroups
    {
    }

    var
        DptKeyPerfInd: Record "Departmental Key Perform Ind";
        PeriodTarget: Record "Performance Targets";
}

