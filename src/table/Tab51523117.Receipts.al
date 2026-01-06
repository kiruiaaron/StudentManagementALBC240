

table 51523117 Receipts
{

    fields
    {
        field(1; No; Code[20])
        {

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                    GenLedgerSetup.GET;
                    // TODO NoSeriesMgt.TestManual(GenLedgerSetup."Receipts No");
                    "No. Series" := '';
                END;
            end;
        }
        field(2; Date; Date)
        {
        }
        field(3; Type; Code[20])
        {
            TableRelation = "Receipts and Payment Types.".Code WHERE(Type = FILTER(Receipt));

            trigger OnValidate()
            begin
                "Account No." := '';
                "Account Name" := '';
                Remarks := '';
                RecPayTypes.RESET;
                RecPayTypes.SETRANGE(RecPayTypes.Code, Type);
                RecPayTypes.SETRANGE(RecPayTypes.Type, RecPayTypes.Type::Receipt);

                IF RecPayTypes.FIND('-') THEN BEGIN
                    "Account Type" := RecPayTypes."Account Type";
                    "Transaction Name" := RecPayTypes.Description;
                    Grouping := RecPayTypes."Default Grouping";

                    IF RecPayTypes."Account Type" = RecPayTypes."Account Type"::"G/L Account" THEN BEGIN
                        RecPayTypes.TESTFIELD(RecPayTypes."G/L Account");
                        "Account No." := RecPayTypes."G/L Account";
                        VALIDATE("Account No.");
                    END;
                END;
            end;
        }
        field(4; "Pay Mode"; Code[20])
        {
            TableRelation = "Pay Modes".Code;

            trigger OnValidate()
            begin
                IF "Cheque No" <> '' THEN
                    "Cheque No" := '';
                IF "Cheque Date" <> 0D THEN
                    "Cheque Date" := 0D;

                IF "Cheque Type" <> '' THEN
                    "Cheque Type" := '';
            end;
        }
        field(5; "Cheque No"; Code[50])
        {

            trigger OnValidate()
            begin
                IF "Pay Mode" = 'CASH' THEN
                    ERROR('This is Applicable for CASH Paymode');
            end;
        }
        field(6; "Cheque Date"; Date)
        {

            trigger OnValidate()
            begin
                IF "Pay Mode" = 'CASH' THEN
                    ERROR('This is Applicable for CASH Paymode');

                GenLedgerSetup.GET;
                //TODOIF CALCDATE(GenLedgerSetup."Cheque Reject Period", "Cheque Date") <= WORKDATE THEN BEGIN
                //ERROR('The cheque date is not within the allowed range.');
                //END;

                IF "Cheque Date" > WORKDATE THEN BEGIN
                    ERROR('The cheque date is not within the allowed range.');
                END;
            end;
        }
        field(7; "Cheque Type"; Code[20])
        {
            TableRelation = "Cheque Types";

            trigger OnValidate()
            begin
                IF "Pay Mode" = 'CASH' THEN
                    ERROR('This is Applicable for CASH Paymode');
            end;
        }
        field(8; "Bank Code"; Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(9; "Received From"; Text[100])
        {
        }
        field(10; "On Behalf Of"; Text[100])
        {
        }
        field(11; Cashier; Code[20])
        {
        }
        field(12; "Account Type"; Option)
        {
            Caption = 'Account Type';
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner";
        }
        field(13; "Account No."; Code[20])
        {
            Caption = 'Account No.';
            TableRelation = IF ("Account Type" = CONST("G/L Account")) "G/L Account"
            ELSE IF ("Account Type" = CONST(Customer)) Customer WHERE("Customer Posting Group" = FIELD(Grouping))
            ELSE IF ("Account Type" = CONST(Vendor)) Vendor
            ELSE IF ("Account Type" = CONST("Bank Account")) "Bank Account"
            ELSE IF ("Account Type" = CONST("Fixed Asset")) "Fixed Asset"
            ELSE IF ("Account Type" = CONST("IC Partner")) "IC Partner";

            trigger OnValidate()
            begin
                "Account Name" := '';

                IF "Account Type" IN ["Account Type"::"G/L Account", "Account Type"::Customer,
                "Account Type"::Vendor, "Account Type"::"IC Partner"] THEN
                    CASE "Account Type" OF
                        "Account Type"::"G/L Account":
                            BEGIN
                                GLAcc.GET("Account No.");
                                "Account Name" := GLAcc.Name;
                                "Global Dimension 1 Code" := '';
                            END;
                        "Account Type"::Customer:
                            BEGIN
                                Cust.GET("Account No.");
                                "Account Name" := Cust.Name;
                                "Global Dimension 1 Code" := Cust."Global Dimension 1 Code";
                            END;
                        "Account Type"::Vendor:
                            BEGIN
                                Vend.GET("Account No.");
                                "Account Name" := Vend.Name;
                                "Global Dimension 1 Code" := Vend."Global Dimension 1 Code";
                            END;
                        "Account Type"::"Bank Account":
                            BEGIN
                                BankAcc.GET("Account No.");
                                "Account Name" := BankAcc.Name;
                                "Global Dimension 1 Code" := BankAcc."Global Dimension 1 Code";
                            END;
                        "Account Type"::"Fixed Asset":
                            BEGIN
                                FA.GET("Account No.");
                                "Account Name" := FA.Description;
                                "Global Dimension 1 Code" := FA."Global Dimension 1 Code";
                            END;
                    END;
            end;
        }
        field(14; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(15; "Account Name"; Text[150])
        {
        }
        field(16; Posted; Boolean)
        {
        }
        field(17; "Date Posted"; Date)
        {
        }
        field(18; "Time Posted"; Time)
        {
        }
        field(19; "Posted By"; Code[20])
        {
        }
        field(20; Amount; Decimal)
        {
        }
        field(21; Remarks; Text[250])
        {
        }
        field(22; "Transaction Name"; Text[100])
        {
        }
        field(23; "Branch Code"; Code[20])
        {
        }
        field(24; "Agent Code"; Code[20])
        {
        }
        field(25; Grouping; Code[20])
        {
            TableRelation = "Customer Posting Group".Code;
        }
        field(26; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(27; "Document No."; Integer)
        {
        }
        field(28; "Reciept Type"; Option)
        {
            OptionMembers = " ","Back Office",Student;
        }
        field(29; Reversed; Boolean)
        {
        }
        field(30; "Reversed By"; Code[20])
        {
        }
        field(31; "Reversed Date"; Date)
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

        IF Posted = TRUE THEN
            ERROR('The transaction has already been posted and therefore cannot be modified.');
    end;

    trigger OnInsert()
    begin

        IF No = '' THEN BEGIN
            GenLedgerSetup.GET;
            //TODOGenLedgerSetup.TESTFIELD(GenLedgerSetup."Back Office Receipts");
            // NoSeriesMgt.InitSeries(GenLedgerSetup."Back Office Receipts", xRec."No. Series", 0D, No, "No. Series");
        END;

        Date := WORKDATE;
        Cashier := USERID;
        /*CashierLinks.RESET;
        CashierLinks.SETRANGE(CashierLinks.Code,USERID);
        IF CashierLinks.FIND('-') THEN BEGIN
        "Branch Code":=CashierLinks."Branch Code";
        END;*/

    end;

    trigger OnModify()
    begin

        IF Posted = TRUE THEN
            ERROR('The transaction has already been posted and therefore cannot be modified.');
    end;

    trigger OnRename()
    begin

        IF Posted = TRUE THEN
            ERROR('The transaction has already been posted and therefore cannot be modified.');
    end;

    var
        GLAcc: Record 15;
        Cust: Record Customer;
        Vend: Record 23;
        FA: Record "Fixed Asset";
        BankAcc: Record 270;
        NoSeriesMgt: Codeunit "No. Series";
        GenLedgerSetup: Record 98;
        RecPayTypes: Record "Receipts and Payment Types.";
}

