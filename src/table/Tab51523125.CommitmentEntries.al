
table 51523125 "Commitment Entries"
{
    DrillDownPageID = 51523015;
    LookupPageID = 51523015;

    fields
    {
        field(1; "Commitment No"; Code[20])
        {

            trigger OnValidate()
            begin
                /*
                IF "Commitment No" <> xRec."Commitment No" THEN BEGIN
                    GenLedgerSetup.GET();
                    NoSeriesMgt.TestManual( GenLedgerSetup."Commitment No");
                     "Commitment No" := '';
                END;
                 */

            end;
        }
        field(2; "Commitment Date"; Date)
        {
        }
        field(3; "Commitment Type"; Option)
        {
            OptionMembers = Committed,Reversal;
        }
        field(4; Account; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(5; "Committed Amount"; Decimal)
        {
        }
        field(6; User; Code[20])
        {
        }
        field(7; OrderNo; Code[20])
        {
        }
        field(8; InvoiceNo; Code[20])
        {
        }
        field(9; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; No; Code[20])
        {
        }
        field(11; "Entry No"; Integer)
        {
            AutoIncrement = false;
        }
        field(12; "Global Dimension 1"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(13; "Global Dimension 2"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(14; Budget; Code[30])
        {
        }
        field(15; Reversed; Boolean)
        {
        }
        field(16; "Dimension 3 Value Code"; Code[20])
        {
            AccessByPermission = TableData 350 = R;
            CaptionClass = GetCaptionClass(3);
            Caption = 'Dimension 3 Value Code';
        }
        field(17; "Dimension 4 Value Code"; Code[20])
        {
            AccessByPermission = TableData 350 = R;
            CaptionClass = GetCaptionClass(4);
            Caption = 'Dimension 4 Value Code';
        }
        field(18; "Commitment Line No"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key2; "Commitment No", "Commitment Type", No)
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key3; OrderNo, "Commitment Type")
        {
            SumIndexFields = "Committed Amount";
        }
        key(Key4; Budget, Account, "Commitment Date")
        {
            SumIndexFields = "Committed Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        /*
       IF "Commitment No" = '' THEN BEGIN
         GenLedgerSetup.GET(GenLedgerSetup."Commitment No");
         GenLedgerSetup.TESTFIELD(GenLedgerSetup."Commitment No");
         NoSeriesMgt.InitSeries(GenLedgerSetup."Commitment No",xRec."No. Series",0D,"Commitment No","No. Series");
       END;
        */

    end;

    var
        GenLedgerSetup: Record 98;
        NoSeriesMgt: Codeunit "No. Series";

    procedure GetCaptionClass(AnalysisViewDimType: Integer): Text[250]
    begin
        /*IF AnalysisView.Code <> "Analysis View Code" THEN
          AnalysisView.GET("Analysis View Code");
        CASE AnalysisViewDimType OF
          1:
            BEGIN
              IF AnalysisView."Dimension 1 Code" <> '' THEN
                EXIT('1,5,' + AnalysisView."Dimension 1 Code");
        
              EXIT(Text000);
            END;
          2:
            BEGIN
              IF AnalysisView."Dimension 2 Code" <> '' THEN
                EXIT('1,5,' + AnalysisView."Dimension 2 Code");
        
              EXIT(Text001);
            END;
          3:
            BEGIN
              IF AnalysisView."Dimension 3 Code" <> '' THEN
                EXIT('1,5,' + AnalysisView."Dimension 3 Code");
        
              EXIT(Text002);
            END;
          4:
            BEGIN
              IF AnalysisView."Dimension 4 Code" <> '' THEN
                EXIT('1,5,' + AnalysisView."Dimension 4 Code");
        
              EXIT(Text003);
            END;
        END;
        */

    end;
}

