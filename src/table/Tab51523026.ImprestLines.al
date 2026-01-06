table 51523026 "Imprest Lines"
{

    fields
    {
        field(1;No;Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                // IF Pay.GET(No) THEN
                // "Imprest Holder":=Pay."Account No.";
            end;
        }
        field(2;"Account No";Code[10])
        {
            Editable = false;
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin
                IF GLAcc.GET("Account No") THEN
                 "Account Name":=GLAcc.Name;
                 GLAcc.TESTFIELD("Direct Posting",TRUE);
               //TODO  "Budgetary Control A/C":=GLAcc."Vote Book Entry";
                 Pay.SETRANGE(Pay."No.",No);
                 Pay.SETRANGE(Type,Pay.Type::Imprest);
                IF Pay.FINDFIRST THEN BEGIN
                 IF Pay."Account No."<>''  THEN
                "Imprest Holder":=Pay."Account No."
                 ELSE
                  ERROR('Please Enter the Customer/Account Number');
                END;
            end;
        }
        field(3;"Account Name";Text[250])
        {
        }
        field(4;Amount;Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                 IF "Currency Factor"<>0 THEN
                   "Amount LCY":=Amount/"Currency Factor"
                  ELSE
                    "Amount LCY":=Amount;
            end;
        }
        field(5;"Due Date";Date)
        {
        }
        field(6;"Imprest Holder";Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(7;"Actual Spent";Decimal)
        {
        }
        field(30;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(41;"Apply to";Code[20])
        {
        }
        field(42;"Apply to ID";Code[20])
        {
        }
        field(44;"Surrender Date";Date)
        {
        }
        field(45;Surrendered;Boolean)
        {
        }
        field(46;"M.R. No";Code[20])
        {
        }
        field(47;"Date Issued";Date)
        {
        }
        field(48;"Type of Surrender";Option)
        {
            OptionMembers = " ",Cash,Receipt;
        }
        field(49;"Dept. Vch. No.";Code[20])
        {
        }
        field(50;"Cash Surrender Amt";Decimal)
        {
        }
        field(51;"Bank/Petty Cash";Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(52;"Surrender Doc No.";Code[20])
        {
        }
        field(53;"Date Taken";Date)
        {
        }
        field(54;Purpose;Text[250])
        {
        }
        field(56;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(2));
        }
        field(79;"Budgetary Control A/C";Boolean)
        {
        }
        field(81;"Shortcut Dimension 3 Code";Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(82;"Shortcut Dimension 4 Code";Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the fourth global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(4));
        }
        field(83;Committed;Boolean)
        {
        }
        field(84;"Advance Type";Code[20])
        {
            TableRelation = "Receipts and Payment Types".Code WHERE (Type=CONST(Imprest));

            trigger OnValidate()
            begin
                ImprestHeader.RESET;
                ImprestHeader.SETRANGE(ImprestHeader."No.",No);
                IF ImprestHeader.FINDFIRST THEN
                  BEGIN
                        //TODO IF (ImprestHeader.Status=ImprestHeader.Status::"9") OR
                        //TODO (ImprestHeader.Status=ImprestHeader.Status::"4")OR
                        //TODO (ImprestHeader.Status=ImprestHeader.Status::"8") THEN
                       ERROR('You Cannot Insert a new record when the status of the document is not Pending');
                  END;

                     RecPay.RESET;
                    RecPay.SETRANGE(RecPay.Code,"Advance Type");
                    RecPay.SETRANGE(RecPay.Type,RecPay.Type::Imprest);
                    IF RecPay.FIND('-') THEN BEGIN
                      "Account No":=RecPay."G/L Account";
                      VALIDATE("Account No");
                    END;
            end;
        }
        field(85;"Currency Factor";Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0:15;
            Editable = false;
            MinValue = 0;

            trigger OnValidate()
            begin
                 IF "Currency Factor"<>0 THEN
                   "Amount LCY":=Amount/"Currency Factor"
                  ELSE
                    "Amount LCY":=Amount;
            end;
        }
        field(86;"Currency Code";Code[10])
        {
            Caption = 'Currency Code';
            Editable = true;
            TableRelation = Currency;
        }
        field(87;"Amount LCY";Decimal)
        {
        }
        field(88;"EFT Bank Account No";Code[20])
        {
        }
        field(89;"EFT Bank Code";Code[20])
        {
        }
        field(90;"EFT Account Name";Text[50])
        {
        }
        field(91;"Unit Amount";Decimal)
        {

            trigger OnValidate()
            begin
                 IF Quantity<>0 THEN
                Amount:=Quantity*"Unit Amount";
                 VALIDATE(Amount);
            end;
        }
        field(92;Quantity;Decimal)
        {

            trigger OnValidate()
            begin
                IF  Quantity<>0 THEN
                Amount:=Quantity*"Unit Amount";
                VALIDATE(Amount);
            end;
        }
        field(93;"Job Grade";Code[20])
        {
            TableRelation = Grades.Grade;
        }
        field(94;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1;No,"Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        ImprestHeader.RESET;
        ImprestHeader.SETRANGE(ImprestHeader."No.",No);
        IF ImprestHeader.FINDFIRST THEN
          BEGIN
                //TODO IF (ImprestHeader.Status=ImprestHeader.Status::"9") OR
                //TODO (ImprestHeader.Status=ImprestHeader.Status::"4")OR
                //TODO (ImprestHeader.Status=ImprestHeader.Status::"8") THEN
                IF "Account No"<>'' THEN
               ERROR('You Cannot Delete this record its status is not Pending');
          END;
          TESTFIELD(Committed,FALSE);
    end;

    trigger OnInsert()
    begin

        ImprestHeader.RESET;
        ImprestHeader.SETRANGE(ImprestHeader."No.",No);
        IF ImprestHeader.FINDFIRST THEN
          BEGIN
            "Date Taken":=ImprestHeader.Date;
            ImprestHeader.TESTFIELD("Responsibility Center");
            ImprestHeader.TESTFIELD("Global Dimension 1 Code");
          //  ImprestHeader.TESTFIELD("Shortcut Dimension 2 Code");
            "Global Dimension 1 Code":=ImprestHeader."Global Dimension 1 Code";
            "Shortcut Dimension 2 Code":=ImprestHeader."Shortcut Dimension 2 Code";
            "Shortcut Dimension 3 Code":=ImprestHeader."Shortcut Dimension 3 Code";
            "Shortcut Dimension 4 Code":=ImprestHeader."Shortcut Dimension 4 Code";
            "Currency Factor":=ImprestHeader."Currency Factor";
            "Currency Code":=ImprestHeader."Currency Code";
          END;
    end;

    trigger OnModify()
    begin

        ImprestHeader.RESET;
        ImprestHeader.SETRANGE(ImprestHeader."No.",No);
        IF ImprestHeader.FINDFIRST THEN
          BEGIN
            //TODO IF (ImprestHeader.Status=ImprestHeader.Status::"9") OR
            // TODO    (ImprestHeader.Status=ImprestHeader.Status::"4")OR
            //  TODO   (ImprestHeader.Status=ImprestHeader.Status::"8") THEN
             // TODO ERROR('You Cannot Modify this record its status is not Pending');

            "Date Taken":=ImprestHeader.Date;
            "Global Dimension 1 Code":=ImprestHeader."Global Dimension 1 Code";
            "Shortcut Dimension 2 Code":=ImprestHeader."Shortcut Dimension 2 Code";
            "Shortcut Dimension 3 Code":=ImprestHeader."Shortcut Dimension 3 Code";
            "Shortcut Dimension 4 Code":=ImprestHeader."Shortcut Dimension 4 Code";
            "Currency Factor":=ImprestHeader."Currency Factor";
            "Currency Code":=ImprestHeader."Currency Code";
          END;

          TESTFIELD(Committed,FALSE);
    end;

    var
        GLAcc: Record "G/L Account";
        Pay: Record "Imprest Header";
        ImprestHeader: Record "Imprest Header";
        RecPay: Record "Receipts and Payment Types";
}

