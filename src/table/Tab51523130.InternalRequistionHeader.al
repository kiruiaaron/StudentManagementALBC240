

table 51523130 "Internal Requistion Header"
{

    fields
    {
        field(1; No; Code[20])
        {

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                    GenLedgerSetup.GET();
                    //todo NoSeriesMgt.TestManual(GenLedgerSetup."Requisition No");
                    No := '';
                END;
            end;
        }
        field(2; "Request date"; Date)
        {
        }
        field(3; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(4; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(5; "Required Date"; Date)
        {
        }
        field(6; "Requester ID"; Code[20])
        {
            Caption = 'Requester ID';
            Editable = false;
            TableRelation = User;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                LoginMgt: Codeunit 418;
            begin
            end;

            trigger OnValidate()
            var
                LoginMgt: Codeunit 418;
            begin
            end;
        }
        field(7; Description; Text[50])
        {
        }
        field(8; "Global Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(0));
        }
        field(9; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; Status; Option)
        {
            OptionMembers = Open,Released,Closed,Rejected,FinDir,CEO;
        }
        field(11; Supplier; Code[20])
        {
            TableRelation = Vendor;
        }
        field(12; CEOApproved; Boolean)
        {
        }
        field(13; "FinancialDir Approved"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        IF Status <> Status::Open THEN;
        // ERROR('You Cannot DELETE an already Released Requisition')
    end;

    trigger OnInsert()
    begin

        /*
        IF No = '' THEN BEGIN
         GenLedgerSetup.GET();
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."Requisition No");
          NoSeriesMgt.InitSeries(GenLedgerSetup."Requisition No",xRec.No,0D,No,No);
        END;
        */
        IF No = '' THEN BEGIN
            GenLedgerSetup.GET();
            //todo GenLedgerSetup.TESTFIELD(GenLedgerSetup."Requisition No");
            //todo NoSeriesMgt.InitSeries(GenLedgerSetup."Requisition No", xRec."No. Series", 0D, No, "No. Series");
        END;



        "Request date" := TODAY;
        "Requester ID" := USERID;

    end;

    var
        NoSeriesMgt: Codeunit "No. Series";
        GenLedgerSetup: Record "Purchases & Payables Setup";
}

