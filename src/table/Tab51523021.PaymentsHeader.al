

table 51523021 "Payments Header"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            Description = 'Stores the reference of the payment voucher in the database';
            Editable = false;
        }
        field(2; Date; Date)
        {
            Description = 'Stores the date when the payment voucher was inserted into the system';
        }
        field(3; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            Editable = false;
            MinValue = 0;
        }
        field(4; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;

            trigger OnValidate()
            begin
                IF PayLinesExist THEN BEGIN
                    ERROR('You first need to delete the existing Payment lines before changing the Currency Code'
                    );
                END ELSE BEGIN
                    "Paying Bank Account" := '';
                    VALIDATE("Paying Bank Account");
                END;
                IF "Currency Code" = xRec."Currency Code" THEN
                    UpdateCurrencyFactor;

                IF "Currency Code" <> xRec."Currency Code" THEN BEGIN
                    UpdateCurrencyFactor;
                END ELSE
                    IF "Currency Code" <> '' THEN
                        UpdateCurrencyFactor;

                //Update Payment Lines
                UpdateLines();
            end;
        }
        field(9; Payee; Text[100])
        {
            Description = 'Stores the name of the person who received the money';
        }
        field(10; "On Behalf Of"; Text[100])
        {
            Description = 'Stores the name of the person on whose behalf the payment voucher was taken';
        }
        field(11; Cashier; Code[20])
        {
            Description = 'Stores the identifier of the cashier in the database';
            Editable = false;

            trigger OnValidate()
            begin
                /*
                 UserDept.RESET;
                UserDept.SETRANGE(UserDept.UserID,Cashier);
                IF UserDept.FIND('-') THEN
                  //"Global Dimension 1 Code":=UserDept.Department;
                */

            end;
        }
        field(16; Posted; Boolean)
        {
            Description = 'Stores whether the payment voucher is posted or not';
        }
        field(17; "Date Posted"; Date)
        {
            Description = 'Stores the date when the payment voucher was posted';
        }
        field(18; "Time Posted"; Time)
        {
            Description = 'Stores the time when the payment voucher was posted';
        }
        field(19; "Posted By"; Code[20])
        {
            Description = 'Stores the name of the person who posted the payment voucher';
        }
        field(20; "Total Payment Amount"; Decimal)
        {
            CalcFormula = Sum("Payment Line".Amount WHERE(No = FIELD("No.")));
            Description = 'Stores the amount of the payment voucher';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Paying Bank Account"; Code[20])
        {
            Description = 'Stores the name of the paying bank account in the database';
            TableRelation = "Bank Account"."No.";

            trigger OnValidate()
            begin

                BankAcc.RESET;
                "Bank Name" := '';

                IF BankAcc.GET("Paying Bank Account") THEN BEGIN
                    // IF "Pay Mode"="Pay Mode"::Cash THEN BEGIN
                    //  IF BankAcc.Test<>BankAcc.Test::"1" THEN
                    //    ERROR('This Payment can only be made against Banks Handling Cash');
                    // END;

                    "Bank Name" := BankAcc.Name;
                    //"Currency Code":=BankAcc."Currency Code";
                    // VALIDATE("Currency Code");
                END;
                PLine.RESET;
                PLine.SETRANGE(PLine.No, "No.");
                PLine.SETRANGE(PLine."Account Type", PLine."Account Type"::"Bank Account");
                PLine.SETRANGE(PLine."Account No.", "Paying Bank Account");
                IF PLine.FINDFIRST THEN
                    ERROR(Text002);
            end;
        }
        field(30; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 1);
                DimVal.SETRANGE(DimVal.Code, "Global Dimension 1 Code");
                IF DimVal.FIND('-') THEN
                    "Function Name" := DimVal.Name;
                UpdateLines;
            end;
        }
        field(35; Status; Option)
        {
            Description = 'Stores the status of the record in the database';
            Editable = true;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(38; "Payment Type"; Option)
        {
            OptionMembers = Normal,"Petty Cash";
        }
        field(56; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 2 Code");
                IF DimVal.FIND('-') THEN
                    "Budget Center Name" := DimVal.Name;
                UpdateLines
            end;
        }
        field(57; "Function Name"; Text[100])
        {
            Description = 'Stores the name of the function in the database';
        }
        field(58; "Budget Center Name"; Text[100])
        {
            Description = 'Stores the name of the budget center in the database';
        }
        field(59; "Bank Name"; Text[100])
        {
            Description = 'Stores the description of the paying bank account in the database';
        }
        field(60; "No. Series"; Code[20])
        {
            Description = 'Stores the number series in the database';
        }
        field(61; Select; Boolean)
        {
            Description = 'Enables the user to select a particular record';
        }
        field(62; "Total VAT Amount"; Decimal)
        {
            CalcFormula = Sum("Payment Line"."VAT Amount" WHERE(No = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Total Witholding Tax Amount"; Decimal)
        {
            CalcFormula = Sum("Payment Line"."Withholding Tax Amount" WHERE(No = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; "Total Net Amount"; Decimal)
        {
            CalcFormula = Sum("Payment Line"."Net Amount" WHERE(No = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "Current Status"; Code[20])
        {
            Description = 'Stores the current status of the payment voucher in the database';
        }
        field(66; "Cheque No."; Code[20])
        {
        }
        field(67; "Pay Mode"; Option)
        {
            OptionMembers = " ",Cash,Cheque,EFT,"Letter of Credit","Custom 3","Custom 4","Custom 5";
        }
        field(68; "Payment Release Date"; Date)
        {
        }
        field(69; "No. Printed"; Integer)
        {
        }
        field(70; "VAT Base Amount"; Decimal)
        {
        }
        field(71; "Exchange Rate"; Decimal)
        {
        }
        field(72; "Currency Reciprical"; Decimal)
        {
        }
        field(73; "Current Source A/C Bal."; Decimal)
        {
        }
        field(74; "Cancellation Remarks"; Text[250])
        {
        }
        field(75; "Register Number"; Integer)
        {
        }
        field(76; "From Entry No."; Integer)
        {
        }
        field(77; "To Entry No."; Integer)
        {
        }
        field(78; "Invoice Currency Code"; Code[10])
        {
            Caption = 'Invoice Currency Code';
            Editable = true;
            TableRelation = Currency;
        }
        field(79; "Total Payment Amount LCY"; Decimal)
        {
            CalcFormula = Sum("Payment Line"."Net Amount" WHERE(No = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(80; "Document Type"; Option)
        {
            OptionMembers = "Payment Voucher","Petty Cash";
        }
        field(81; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                DimVal.RESET;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 3 Code");
                IF DimVal.FIND('-') THEN
                    Dim3 := DimVal.Name
            end;
        }
        field(82; "Shortcut Dimension 4 Code"; Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));

            trigger OnValidate()
            begin
                DimVal.RESET;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 4 Code");
                IF DimVal.FIND('-') THEN
                    Dim4 := DimVal.Name
            end;
        }
        field(83; Dim3; Text[250])
        {
        }
        field(84; Dim4; Text[250])
        {
        }
        field(85; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center BR";

            trigger OnValidate()
            begin

                TESTFIELD(Status, Status::Open);

                IF PayLinesExist THEN BEGIN
                    ERROR('You first need to delete the existing Payment lines before changing the Responsibility Center');
                END ELSE BEGIN
                    "Currency Code" := '';
                    VALIDATE("Currency Code");
                    "Paying Bank Account" := '';
                    VALIDATE("Paying Bank Account");
                END;


                /* IF NOT UserMgt.CheckRespCenter(1, "Responsibility Center") THEN
                    ERROR(
                      Text001,
                      RespCenter.TABLECAPTION, UserMgt.GetPurchasesFilter); *///TODO
                /*
               "Location Code" := UserMgt.GetLocation(1,'',"Responsibility Center");
               IF "Location Code" = '' THEN BEGIN
                 IF InvtSetup.GET THEN
                   "Inbound Whse. Handling Time" := InvtSetup."Inbound Whse. Handling Time";
               END ELSE BEGIN
                 IF Location.GET("Location Code") THEN;
                 "Inbound Whse. Handling Time" := Location."Inbound Whse. Handling Time";
               END;

               UpdateShipToAddress;
                  */
                /*
             CreateDim(
               DATABASE::"Responsibility Center","Responsibility Center",
               DATABASE::Vendor,"Pay-to Vendor No.",
               DATABASE::"Salesperson/Purchaser","Purchaser Code",
               DATABASE::Campaign,"Campaign No.");

             IF xRec."Responsibility Center" <> "Responsibility Center" THEN BEGIN
               RecreatePurchLines(FIELDCAPTION("Responsibility Center"));
               "Assigned User ID" := '';
             END;
               */

            end;
        }
        field(86; "Cheque Type"; Option)
        {
            OptionMembers = " ","Computer Check","Manual Check";
        }
        field(87; "Total Retention Amount"; Decimal)
        {
            CalcFormula = Sum("Payment Line"."Retention  Amount" WHERE(No = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(88; "Payment Narration"; Text[250])
        {
        }
        field(89; "Serial No"; Code[20])
        {

            trigger OnValidate()
            begin
                PHeader.RESET;
                PHeader.SETRANGE(PHeader."Serial No", "Serial No");
                IF PHeader.COUNT > 0 THEN ERROR('Serial No ' + FORMAT("Serial No") + ' already exists');
            end;
        }
        field(90; "Account No"; Code[20])
        {
            //TODO TableRelation = Customer."No." WHERE("Customer Posting Group" = CONST(IMPREST));

            trigger OnValidate()
            begin
                IF Cust.GET("Account No") THEN
                    Payee := Cust.Name;
            end;
        }
        field(91; "Total PAYE Amount"; Decimal)
        {
            FieldClass = Normal;
        }
        field(92; "Reference No."; Code[20])
        {
        }
        field(93; "Cheque Printed"; Boolean)
        {
        }
        field(94; "Apply to Document Type"; Option)
        {
            OptionCaption = ' ,Imprest,Claim,Petty Cash';
            OptionMembers = " ",Imprest,Claim,"Petty Cash";

            trigger OnValidate()
            begin
                CheckImprestAttachedToPV;
            end;
        }
        field(95; "Apply to Document No"; Code[20])
        {
            TableRelation = IF ("Apply to Document Type" = CONST(Imprest)) "Imprest Header" WHERE(Status = CONST(Released),
                                                                                               Type = CONST(Imprest))
            ELSE IF ("Apply to Document Type" = CONST(Claim)) "Payments Header" WHERE("Payment Type" = CONST("Petty Cash"))
            ELSE IF ("Apply to Document Type" = CONST("Petty Cash")) "Imprest Header" WHERE(Status = CONST(Released),
                                                                                                                                                                          Type = CONST("Petty Cash"));

            trigger OnValidate()
            var
                FileAttachmentRec: Record "File Attachment";
                FileAttachmentCopy: Record "File Attachment";
                DocumentAttachmentManagementCu: Codeunit "Document Attachment Management";
            begin
                IF "Apply to Document Type" = "Apply to Document Type"::Imprest THEN BEGIN
                    IF ImpH.GET(Rec."Apply to Document No") THEN BEGIN
                        //copy record links
                        RecordMatchMgt.CopyLinks(ImpH, Rec);
                        //
                        //move attachments
                        DocumentAttachmentManagementCu.MoveAttachment(ImpH."No.", "No.");


                        //
                        CheckImprestAttachedToPV;
                        "Memo No." := ImpH."Memo No.";
                        "Global Dimension 1 Code" := ImpH."Global Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := ImpH."Shortcut Dimension 2 Code";
                        VALIDATE("Shortcut Dimension 2 Code");
                        "Imprest No." := ImpH."No.";
                        Payee := ImpH.Payee;
                        "On Behalf Of" := ImpH.Payee;
                        "Payment Narration" := ImpH.Purpose;
                        VALIDATE("Shortcut Dimension 3 Code", ImpH."Shortcut Dimension 3 Code");
                        VALIDATE("Shortcut Dimension 4 Code", ImpH."Shortcut Dimension 4 Code");

                        ImpLines.RESET;
                        ImpLines.SETRANGE(ImpLines.No, "Apply to Document No");
                        IF ImpLines.FIND('-') THEN BEGIN
                            REPEAT
                                PLine.INIT;
                                PLine.No := "No.";
                                PLine.Type := 'IMPREST';
                                PLine."Line No." := PLine."Line No." + 100;
                                PLine."Account No." := ImpLines."Imprest Holder";
                                PLine.Date := WORKDATE;
                                PLine."Account Type" := PLine."Account Type"::Customer;
                                PLine."Account Name" := PADSTR(ImpLines."Account Name", 150);
                                PLine.Amount := ImpLines.Amount;
                                PLine.VALIDATE(PLine.Amount);
                                PLine."Global Dimension 1 Code" := ImpLines."Global Dimension 1 Code";
                                PLine."Shortcut Dimension 2 Code" := PLine."Shortcut Dimension 2 Code";
                                PLine."Shortcut Dimension 3 Code" := PLine."Shortcut Dimension 3 Code";
                                PLine.INSERT;
                            UNTIL ImpLines.NEXT = 0;
                        END;
                    END;

                    ImpH."Pv Created" := TRUE;
                    ImpH."Payment Voucher No" := "No.";
                    ImpH.MODIFY;

                END ELSE IF "Apply to Document Type" = "Apply to Document Type"::"Petty Cash" THEN BEGIN
                    IF ImpH.GET(Rec."Apply to Document No") THEN BEGIN
                        //copy record links
                        RecordMatchMgt.CopyLinks(ImpH, Rec);
                        //move attachments
                        DocumentAttachmentManagementCu.MoveAttachment(ImpH."No.", "No.");

                        //check if already attached
                        CheckImprestAttachedToPV;
                        "Memo No." := ImpH."Memo No.";

                        "Global Dimension 1 Code" := ImpH."Global Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := ImpH."Shortcut Dimension 2 Code";
                        VALIDATE("Shortcut Dimension 2 Code");
                        "Imprest No." := ImpH."No.";
                        Payee := ImpH.Payee;
                        "On Behalf Of" := ImpH.Payee;
                        "Payment Narration" := ImpH.Purpose;
                        VALIDATE("Shortcut Dimension 3 Code", ImpH."Shortcut Dimension 3 Code");
                        VALIDATE("Shortcut Dimension 4 Code", ImpH."Shortcut Dimension 4 Code");

                        ImpH."Pv Created" := TRUE;
                        ImpH."Payment Voucher No" := "No.";
                        ImpH.MODIFY;

                        ImpLines.RESET;
                        ImpLines.SETRANGE(ImpLines.No, "Apply to Document No");
                        IF ImpLines.FIND('-') THEN BEGIN
                            REPEAT
                                PLine.INIT;
                                PLine.No := "No.";
                                PLine.VALIDATE(Type, ImpLines."Advance Type");
                                PLine."Line No." := PLine."Line No." + 100;
                                PLine."Account Type" := PLine."Account Type"::"G/L Account";
                                PLine.VALIDATE("Account No.", ImpLines."Account No");
                                PLine.Date := WORKDATE;

                                PLine."Account Name" := PADSTR(ImpLines."Account Name", 150);
                                PLine.Amount := ImpLines.Amount;
                                PLine.VALIDATE(PLine.Amount);
                                PLine."Global Dimension 1 Code" := ImpLines."Global Dimension 1 Code";
                                PLine."Shortcut Dimension 2 Code" := PLine."Shortcut Dimension 2 Code";
                                PLine."Shortcut Dimension 3 Code" := PLine."Shortcut Dimension 3 Code";
                                PLine.INSERT;
                            UNTIL ImpLines.NEXT = 0;
                        END;
                    END;
                END;
            end;
        }
        field(96; "Imprest No."; Code[20])
        {
        }
        field(97; "Claim No."; Code[20])
        {
        }
        field(98; "No of Approvals"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(99; "Pending Approver"; Code[50])
        {
            CalcFormula = Lookup("Approval Entry"."Approver ID" WHERE(Status = FILTER(Open),
                                                                       "Document No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(100; "Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(101; "Bank Payment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',EFT,RTGS,TT,Mobile Money';
            OptionMembers = ,EFT,RTGS,TT,"Mobile Money";
        }
        field(102; "Charge Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,OUR,BEN,SHA';
            OptionMembers = " ",OUR,BEN,SHA;
        }
        field(103; "Debit Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,SD,MD';
            OptionMembers = " ",SD,MD;
        }
        field(104; "Paying Mobile Phone No."; Text[100])
        {
            Caption = 'Phone No.';
            DataClassification = ToBeClassified;
            ExtendedDatatype = PhoneNo;
        }
        field(105; "Deal Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(106; "Deal Reference No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(107; "Sent to Bank"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "Responsibility Center")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        /* IF (Status = Status::"9") OR (Status = Status::"4") OR (Status = Status::"8") THEN
            ERROR('You Cannot Delete this record'); *///TODO
    end;

    trigger OnInsert()
    begin

        IF "No." = '' THEN BEGIN
            GenLedgerSetup.GET;
            IF "Payment Type" = "Payment Type"::Normal THEN BEGIN
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."Normal Payments No");
                NoSeriesMgt.InitSeries(GenLedgerSetup."Normal Payments No", xRec."No. Series", 0D, "No.", "No. Series");
            END
            ELSE BEGIN
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."Petty Cash Payments No");
                NoSeriesMgt.InitSeries(GenLedgerSetup."Petty Cash Payments No", xRec."No. Series", 0D, "No.", "No. Series");
            END;
        END;
        UserTemplate.RESET;
        UserTemplate.SETRANGE(UserTemplate.UserID, USERID);
        IF UserTemplate.FINDFIRST THEN BEGIN
            IF "Payment Type" = "Payment Type"::"Petty Cash" THEN BEGIN
                //UserTemplate.TESTFIELD(UserTemplate."Default Petty Cash Bank");
                // "Paying Bank Account":=UserTemplate."Default Petty Cash Bank";
            END ELSE BEGIN
                "Paying Bank Account" := UserTemplate."Default Payment Bank";
            END;
            VALIDATE("Paying Bank Account");
        END;

        Date := WORKDATE;
        Cashier := USERID;
        VALIDATE(Cashier);
    end;

    trigger OnModify()
    begin

        IF Status = Status::Open THEN
            UpdateLines();

        /*IF (Status=Status::Approved) OR (Status=Status::Posted) THEN
           ERROR('You Cannot modify an already approved/posted document');*/

    end;

    var
        CStatus: Code[20];
        UserTemplate: Record "Cash Office User Template";
        GLAcc: Record 15;
        Cust: Record Customer;
        Vend: Record 23;
        FA: Record "Fixed Asset";
        BankAcc: Record 270;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GenLedgerSetup: Record "Cash Office Setup";
        RecPayTypes: Record "Receipts and Payment Types";
        GLAccount: Record 15;
        EntryNo: Integer;
        SingleMonth: Boolean;
        DateFrom: Date;
        DateTo: Date;
        Budget: Decimal;
        CurrMonth: Code[10];
        CurrYR: Code[10];
        BudgDate: Text[30];
        BudgetDate: Date;
        YrBudget: Decimal;
        BudgetDateTo: Date;
        BudgetAvailable: Decimal;
        GenLedSetup: Record 98;
        "Total Budget": Decimal;
        CommittedAmount: Decimal;
        MonthBudget: Decimal;
        Expenses: Decimal;
        Header: Text[250];
        "Date From": Text[30];
        "Date To": Text[30];
        LastDay: Date;
        TotAmt: Decimal;
        DimVal: Record "Dimension Value";
        PLine: Record "Payment Line";
        RespCenter: Record "Responsibility Center BR";
        UserMgt: Codeunit "User Setup Management BR";
        CurrExchRate: Record 330;
        PayLine: Record "Payment Line";
        PHeader: Record "Payments Header";
        ImpLines: Record "Imprest Lines";
        ImpH: Record "Imprest Header";
        Text001: Label 'Your identification is set up to process from %1 %2 only.';
        Text002: Label 'There is an Account number on the  payment lines the same as Paying Bank Account you are trying to select.';
        RecordMatchMgt: Codeunit 447;

    local procedure UpdateCurrencyFactor()
    var
        CurrencyDate: Date;
    begin
        IF "Currency Code" <> '' THEN BEGIN
            CurrencyDate := Date;
            "Currency Factor" := CurrExchRate.ExchangeRate(CurrencyDate, "Currency Code");
        END ELSE
            "Currency Factor" := 0;
    end;

    procedure UpdateLines()
    begin
        PLine.RESET;
        PLine.SETRANGE(PLine.No, "No.");
        IF PLine.FINDFIRST THEN BEGIN
            REPEAT
                PLine."Global Dimension 1 Code" := "Global Dimension 1 Code";
                PLine."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
                PLine."Shortcut Dimension 3 Code" := "Shortcut Dimension 3 Code";
                PLine."Shortcut Dimension 4 Code" := "Shortcut Dimension 4 Code";
                PLine."Currency Factor" := "Currency Factor";
                PLine."Paying Bank Account" := "Paying Bank Account";
                PayLine."Payment Type" := "Payment Type";
                PLine.VALIDATE("Currency Factor");
                PLine.MODIFY;
            UNTIL PLine.NEXT = 0;
        END;
    end;

    procedure PayLinesExist(): Boolean
    begin
        PayLine.RESET;
        PayLine.SETRANGE("Payment Type", "Payment Type");
        PayLine.SETRANGE(No, "No.");
        EXIT(PayLine.FINDFIRST);
    end;

    local procedure CheckImprestAttachedToPV()
    begin
        IF "Apply to Document No" <> '' THEN BEGIN
            PHeader.SETRANGE("Apply to Document No", "Apply to Document No");
            IF PHeader.FINDFIRST THEN
                ERROR('Payment no %1 already attached to document no %2', PHeader."No.", "Apply to Document No");
        END;
    end;
}

