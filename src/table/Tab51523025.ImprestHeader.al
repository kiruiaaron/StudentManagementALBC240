

table 51523025 "Imprest Header"
{
    DrillDownPageID = 51523507;
    LookupPageID = 51523507;

    fields
    {
        field(1; "No."; Code[20])
        {
            Description = 'Stores the reference of the payment voucher in the database';
            NotBlank = false;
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
            Editable = true;
            TableRelation = Currency;

            trigger OnValidate()
            begin
                IF ImpLinesExist THEN BEGIN
                    ERROR('You first need to delete the existing imprest lines before changing the Currency Code'
                    );
                END;

                IF "Currency Code" = xRec."Currency Code" THEN
                    UpdateCurrencyFactor;

                IF "Currency Code" <> xRec."Currency Code" THEN BEGIN
                    UpdateCurrencyFactor;
                    //RecreatePurchLines(FIELDCAPTION("Currency Code"));
                END ELSE
                    IF "Currency Code" <> '' THEN
                        UpdateCurrencyFactor;

                UpdateHeaderToLine;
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
        field(11; Cashier; Code[25])
        {
            Description = 'Stores the identifier of the cashier in the database';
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
            TableRelation = "Bank Account"."No." WHERE("Currency Code" = FIELD("Currency Code"));

            trigger OnValidate()
            begin
                BankAcc.RESET;
                "Bank Name" := '';
                IF BankAcc.GET("Paying Bank Account") THEN BEGIN
                    "Bank Name" := BankAcc.Name;
                    // "Currency Code":=BankAcc."Currency Code";   //Currency Being determined first before document is released for approval
                    // VALIDATE("Currency Code");
                END;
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

                UpdateHeaderToLine;
            end;
        }
        field(35; Status; Option)
        {
            Description = 'Stores the status of the record in the database';
            Editable = false;
            OptionCaption = 'Open,Pending Approaval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(38; "Payment Type"; Option)
        {
            OptionCaption = 'Imprest,Petty Cash';
            OptionMembers = Imprest,"Petty Cash";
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

                UpdateHeaderToLine;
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
            CalcFormula = Sum("Imprest Lines".Amount WHERE(No = FIELD("No.")));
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
        field(79; "Total Net Amount LCY"; Decimal)
        {
            CalcFormula = Sum("Imprest Lines"."Amount LCY" WHERE(No = FIELD("No.")));
            Editable = false;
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
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 3 Code");
                IF DimVal.FIND('-') THEN BEGIN
                    "Department Name" := DimVal.Name;
                END;

                UpdateHeaderToLine;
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
                    Dim4 := DimVal.Name;

                UpdateHeaderToLine;
            end;
        }
        field(83; "Department Name"; Text[250])
        {
            Editable = false;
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
                /* IF NOT UserMgt.CheckRespCenter(1, "Shortcut Dimension 3 Code") THEN
                    ERROR(
                      Text001,
                      RespCenter.TABLECAPTION, UserMgt.GetPurchasesFilter); *///todo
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
        field(86; "Account Type"; Option)
        {
            Caption = 'Account Type';
            Editable = false;
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner";
        }
        field(87; "Account No."; Code[20])
        {
            Caption = 'Account No.';
            Editable = true;
            /* TableRelation = IF ("Account Type" = CONST(Customer)) Customer WHERE("Customer Type" = FILTER(Customer),
                                                                              "Customer Posting Group" = FILTER(IMPREST | ADVANCE-ST)); *///todo

            trigger OnValidate()
            begin
                ImprestHeaderRec.RESET;
                ImprestHeaderRec.SETRANGE("Account No.", "Account No.");
                ImprestHeaderRec.SETRANGE(Posted, TRUE);
                ImprestHeaderRec.SETRANGE("Surrender Status", "Surrender Status"::" ");
                //IF ImprestHeaderRec.FINDFIRST THEN
                //ERROR('Imprest %1 has yet to be surrendered!',ImprestHeaderRec."No.");

                Cust.RESET;
                IF Cust.GET("Account No.") THEN BEGIN
                    Cust.TESTFIELD("Gen. Bus. Posting Group");
                    Cust.TESTFIELD(Blocked, Cust.Blocked::" ");
                    Payee := Cust.Name;
                    "On Behalf Of" := Cust.Name;

                    //Check CreditLimit Here In cases where you have a credit limit set for employees
                    Cust.CALCFIELDS(Cust."Balance (LCY)");
                    IF Cust."Balance (LCY)" > Cust."Credit Limit (LCY)" THEN
                        IF CONFIRM('The allowable unaccounted balance of ' + FORMAT(Cust."Credit Limit (LCY)")
                        + ' has been exceeded do you want to proceed?') = FALSE THEN
                            ERROR('Process Aborted');


                END;
            end;
        }
        field(88; "Surrender Status"; Option)
        {
            OptionCaption = ' ,Full,Partial,PendingPost';
            OptionMembers = " ",Full,Partial,PendingPost;
        }
        field(89; Purpose; Text[250])
        {
        }
        field(90; "Serial No"; Code[20])
        {

            trigger OnValidate()
            begin
                PHeader.RESET;
                PHeader.SETRANGE(PHeader."Serial No", "Serial No");
                IF PHeader.COUNT > 0 THEN ERROR('Serial No ' + FORMAT("Serial No") + ' already exists');
            end;
        }
        field(91; "Customer Bank Account No."; Code[20])
        {
            TableRelation = "Customer Bank Account".Code WHERE("Customer No." = FIELD("Account No."));
        }
        field(92; "Payment Voucher No"; Code[20])
        {
        }
        field(93; "No of Approvals"; Integer)
        {
            /* CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST(Imprest),
                                                        "Document No." = FIELD("No."),
                                                        Status = FILTER(Open | Created | Approved))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(94; "Pending  Approvals"; Integer)
        {
            /* CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST(Imprest),
                                                        "Document No." = FIELD("No."),
                                                        Status = FILTER(Open | Created))); *///todo
            Editable = false;
            FieldClass = FlowField;
        }
        field(95; "Pv Created"; Boolean)
        {
            Editable = false;
        }
        field(96; Type; Option)
        {
            Editable = false;
            OptionCaption = 'Imprest,Petty Cash';
            OptionMembers = Imprest,"Petty Cash";
        }
        field(97; "Is Travel"; Boolean)
        {
        }
        field(98; "Nature of Business"; Option)
        {
            OptionCaption = ' ,Conference,Training,Meeting,Others';
            OptionMembers = " ",Conference,Training,Meeting,Others;

            trigger OnValidate()
            begin
                TESTFIELD("Location Type");
            end;
        }
        field(99; "Date Commenced"; Date)
        {

            trigger OnValidate()
            begin
                TESTFIELD("Location Type");
            end;
        }
        field(100; "Date Resumed Duty"; Date)
        {

            trigger OnValidate()
            begin
                TESTFIELD("Location Type");
            end;
        }
        field(101; "Contact Person Code"; Code[10])
        {
        }
        field(102; "Contact Person Name"; Text[50])
        {
        }
        field(103; "Contact Person Designation"; Text[50])
        {
        }
        field(104; "Contact Person Telephone"; Text[50])
        {
        }
        field(105; Designation; Text[70])
        {
        }
        field(106; Grade; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = Grades;
        }
        field(107; "Location Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Within Nairobi,Outside Nairobi';
            OptionMembers = " ","Within Nairobi","Outside Nairobi";

            trigger OnValidate()
            begin
                ImpLines.RESET;
                ImpLines.SETRANGE(No, "No.");
                IF ImpLines.FINDFIRST THEN BEGIN
                    IF CONFIRM('Other Imprest Line(s) exists, do you want to delete?') THEN
                        ImpLines.DELETEALL;
                END;
                IF "Location Type" = "Location Type"::"Within Nairobi" THEN BEGIN
                    GradeRateRec.RESET;
                    GradeRateRec.SETRANGE(Grade, Grade);
                    IF GradeRateRec.FINDFIRST THEN
                        REPEAT
                            LineNo += 10000;
                            ImpLines.INIT;
                            ImpLines.No := "No.";
                            ImpLines."Line No." := LineNo;
                            ImpLines.VALIDATE("Advance Type", GradeRateRec."Rate Code");
                            ImpLines.VALIDATE("Unit Amount", GradeRateRec."Rate Amount(Nairobi)");
                            ImpLines.INSERT;
                        UNTIL GradeRateRec.NEXT = 0
                END ELSE IF "Location Type" = "Location Type"::"Outside Nairobi" THEN BEGIN
                    GradeRateRec.RESET;
                    GradeRateRec.SETRANGE(Grade, Grade);
                    IF GradeRateRec.FINDFIRST THEN
                        REPEAT
                            LineNo += 10000;
                            ImpLines.INIT;
                            ImpLines.No := "No.";
                            ImpLines."Line No." := LineNo;
                            ImpLines.VALIDATE("Advance Type", GradeRateRec."Rate Code");
                            ImpLines.VALIDATE("Unit Amount", GradeRateRec."Rate Amount- Outside Nairobi");
                            ImpLines.INSERT;
                        UNTIL GradeRateRec.NEXT = 0
                END;
            end;
        }
        field(108; "Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Memo Header"."No." WHERE("Approval Status" = FILTER(Approved),
                                                     "Department Code" = FIELD("Shortcut Dimension 3 Code"),
                                                     "User ID" = FIELD(Cashier));

            trigger OnValidate()
            var
                FileAttachmentRec: Record "File Attachment";
                FileAttachmentCopy: Record "File Attachment";
            begin
                MemoHeader.RESET;
                MemoHeader.SETRANGE("No.", "Memo No.");
                IF MemoHeader.FINDFIRST THEN BEGIN
                    RecordLinkManagement.CopyLinks(MemoHeader, Rec);
                    //move attachments
                    DocumentAttachmentManagementCu.MoveAttachment("Memo No.", "No.");
                    "Sourcing Type" := MemoHeader."Sourcing Type";//sourcing type
                    "Memo Category" := MemoHeader.Category;
                END;
            end;
        }
        field(109; "Sourcing Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Multiple Sourcing,Single Sourcing';
            OptionMembers = "Multiple Sourcing","Single Sourcing";
        }
        field(110; "Memo Category"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Memo Category";
        }
        field(112; "Mode of Payment"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,MPESA,Bank Transfer';
            OptionMembers = " ",MPESA,"Bank Transfer";
        }
        field(114; "Paying Mobile Phone No."; Text[100])
        {
            Caption = 'Phone No.';
            DataClassification = ToBeClassified;
            ExtendedDatatype = PhoneNo;
        }
        field(115; "Graduation Memo No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Memo Header"."No." WHERE("Approval Status" = FILTER(Approved),
                                                     "Department Code" = FIELD("Shortcut Dimension 3 Code"));

            trigger OnValidate()
            var
                FileAttachmentRec: Record "File Attachment";
                FileAttachmentCopy: Record "File Attachment";
            begin
                MemoHeader.RESET;
                MemoHeader.SETRANGE("No.", "Graduation Memo No.");
                IF MemoHeader.FINDFIRST THEN BEGIN
                    RecordLinkManagement.CopyLinks(MemoHeader, Rec);
                    //move attachments
                    DocumentAttachmentManagementCu.MoveAttachment("Graduation Memo No.", "No.");
                    "Sourcing Type" := MemoHeader."Sourcing Type";//sourcing type
                    "Memo Category" := MemoHeader.Category;
                END;
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Account No.", Payee, Purpose)
        {
        }
    }

    trigger OnDelete()
    begin

        TESTFIELD(Status, Status::Open);
    end;

    trigger OnInsert()
    var
        EmployeeRec: Record Employee;
    begin

        IF "No." = '' THEN BEGIN
            GenLedgerSetup.GET;
            IF Type = Type::Imprest THEN BEGIN
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."Imprest Req No");
                NoSeriesMgt.InitSeries(GenLedgerSetup."Imprest Req No", xRec."No. Series", 0D, "No.", "No. Series");
                IF UserSetup.GET(USERID) THEN BEGIN
                    //todo "Account No." := UserSetup."Imprest Account";
                    //todo HREmployee.GET(UserSetup."Employee ID");
                    HREmployee.TESTFIELD("Job Grade");
                    Grade := HREmployee."Job Grade";
                    // IF EmployeeRec.GET(UserSetup."Employee ID") THEN
                    //   "Account No.":=EmployeeRec.;
                END;

            END ELSE IF Type = Type::"Petty Cash" THEN BEGIN
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."Petty Cash Request Nos");
                NoSeriesMgt.InitSeries(GenLedgerSetup."Petty Cash Request Nos", xRec."No. Series", 0D, "No.", "No. Series");
            END;
            //    //get account no from employee
        END;


        /*
        UserTemplate.RESET;
        UserTemplate.SETRANGE(UserTemplate.UserID,USERID);
        IF UserTemplate.FINDFIRST THEN
          BEGIN
            "Paying Bank Account":=UserTemplate."Default Payment Bank";
            VALIDATE("Paying Bank Account");
          END;
           */

        Date := WORKDATE;
        Cashier := USERID;
        VALIDATE(Cashier);
        "Responsibility Center" := 'MAIN';
        //
        IF UserSetup.GET(USERID) THEN BEGIN
            //UserSetup.TESTFIELD("Imprest Account");
            "Account Type" := "Account Type"::Customer;
            //todo  "Account No." := UserSetup."Imprest Account";
            VALIDATE("Account No.");
        END ELSE
            ERROR('User must be setup under User Setup and their respective Account Entered');

    end;

    trigger OnModify()
    begin

        IF Status = Status::Open THEN
            UpdateHeaderToLine;

        /* IF (Status=Status::Approved) OR (Status=Status::Posted)OR (Status=Status::"Pending Approval") THEN
            ERROR('You Cannot Modify this record its status is not Pending');*/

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
        RespCenter: Record "Responsibility Center BR";
        UserMgt: Codeunit "User Setup Management BR";
        Pline: Record "Imprest Lines";
        CurrExchRate: Record 330;
        ImpLines: Record "Imprest Lines";
        UserSetup: Record "User Setup";
        PHeader: Record "Imprest Header";
        Text001: Label 'Your identification is set up to process from %1 %2 only.';
        ImprestHeaderRec: Record "Imprest Header";
        HREmployee: Record "HR Employee";
        GradeRateRec: Record "Grade Rate";
        LineNo: Integer;
        RecordLinkManagement: Codeunit 447;
        MemoHeader: Record "Memo Header";
        DocumentAttachmentManagementCu: Codeunit "Document Attachment Management";

    procedure UpdateHeaderToLine()
    var
        PayLine: Record "Imprest Lines";
    begin
        PayLine.RESET;
        PayLine.SETRANGE(PayLine.No, "No.");
        IF PayLine.FIND('-') THEN BEGIN
            REPEAT
                PayLine."Imprest Holder" := "Account No.";
                PayLine."Global Dimension 1 Code" := "Global Dimension 1 Code";
                PayLine."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
                PayLine."Shortcut Dimension 3 Code" := "Shortcut Dimension 3 Code";
                PayLine."Shortcut Dimension 4 Code" := "Shortcut Dimension 4 Code";
                PayLine."Currency Code" := "Currency Code";
                PayLine."Currency Factor" := "Currency Factor";
                PayLine.VALIDATE("Currency Factor");
                PayLine.MODIFY;
            UNTIL PayLine.NEXT = 0;
        END;
    end;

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

    procedure ImpLinesExist(): Boolean
    begin
        ImpLines.RESET;
        ImpLines.SETRANGE(No, "No.");
        EXIT(ImpLines.FINDFIRST);
    end;
}

