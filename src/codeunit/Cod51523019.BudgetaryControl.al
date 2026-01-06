

codeunit 51523019 "Budgetary Control"
{

    trigger OnRun()
    begin
    end;

    var
        BCSetup: Record "Budgetary Control Setup";
        DimMgt: Codeunit 408;
        ShortcutDimCode: array[8] of Code[20];
        BudgetGL: Code[20];
        Text0001: Label 'You Have exceeded the Budget by ';
        Text0002: Label ' Do you want to Continue?';
        Text0003: Label 'There is no Budget to Check against do you wish to continue?';
        EntryNo: Integer;

    procedure CheckPurchase(var PurchHeader: Record 38)
    var
        PurchLine: Record 39;
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 366;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        Commitments: Record 51523125;
        CommittedLines: Record 51523125;
        GLBudgetEntry: Record 96;
    begin
        //First Update Analysis View
        //PurchHeader.TESTFIELD(Department);
        UpdateAnalysisView();
        Commitments.RESET;
        IF Commitments.FIND('+') THEN
            EntryNo := Commitments."Entry No";

        Commitments.RESET;
        Commitments.SETRANGE("Commitment Type", Commitments."Commitment Type"::Committed);
        Commitments.SETRANGE(Reversed, FALSE);
        Commitments.SETRANGE("Commitment No", PurchHeader."No.");
        IF Commitments.FINDFIRST THEN
            ERROR('Ùommittment entries Already Exist for this Document');
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (PurchHeader."Document Date" < BCSetup."Current Budget Start Date") THEN BEGIN
                ERROR('The Current Date %1 In The Order Does Not Fall Within Budget Dates %2 - %3', PurchHeader."Document Date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");
            END
            ELSE IF (PurchHeader."Document Date" > BCSetup."Current Budget End Date") THEN BEGIN
                ERROR('The Current Date %1 In The Order Does Not Fall Within Budget Dates %2 - %3', PurchHeader."Document Date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");

            END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
            //Get Commitment Lines

            //IF Commitments.FIND('+') THEN
            //EntryNo:=Commitments."Line No.";



            //uncommitt Purcahse requisition lines & commit the PO
            ReversePRLinesEntries(0, PurchHeader."No.");


            //get the lines related to the payment header
            PurchLine.RESET;
            PurchLine.SETRANGE(PurchLine."Document Type", PurchHeader."Document Type");
            PurchLine.SETRANGE(PurchLine."Document No.", PurchHeader."No.");
            IF PurchLine.FINDFIRST THEN BEGIN
                REPEAT
                    //ShortcutDimCode[3] := PurchHeader.Department;//TODO
                    /* no longer there in new versions
                             //Get the Dimension Here
                               IF PurchLine."Line No." <> 0 THEN
                                    DimMgt.ShowDocDim(
                                      DATABASE::"Purchase Line",PurchLine."Document Type",PurchLine."Document No.",
                                      PurchLine."Line No.",ShortcutDimCode)
                                  ELSE
                                    DimMgt.ShowTempDim(ShortcutDimCode);
                             //Had to be put here for the sake of Calculating Individual Line Entries
                             */
                    //check the type of account in the payments line
                    //Item
                    IF PurchLine.Type = PurchLine.Type::Item THEN BEGIN
                        Item.RESET;
                        IF NOT Item.GET(PurchLine."No.") THEN
                            ERROR('Item Does not Exist');

                        //Item.TESTFIELD("Item G/L Budget Account");//TODO
                        // BudgetGL := Item."Item G/L Budget Account";//TODO
                    END;

                    IF PurchLine.Type = PurchLine.Type::"Fixed Asset" THEN BEGIN
                        FixedAssetsDet.RESET;
                        FixedAssetsDet.SETRANGE(FixedAssetsDet."No.", PurchLine."No.");
                        IF FixedAssetsDet.FIND('-') THEN BEGIN
                            FAPostingGRP.RESET;
                            FAPostingGRP.SETRANGE(FAPostingGRP.Code, FixedAssetsDet."FA Posting Group");
                            IF FAPostingGRP.FIND('-') THEN
                                IF PurchLine."FA Posting Type" = PurchLine."FA Posting Type"::Maintenance THEN BEGIN
                                    BudgetGL := FAPostingGRP."Maintenance Expense Account";
                                    IF BudgetGL = '' THEN
                                        ERROR('Ensure Fixed Asset No %1 has the Maintenance G/L Account', PurchLine."No.");
                                END ELSE BEGIN
                                    BudgetGL := FAPostingGRP."Acquisition Cost Account";
                                    IF BudgetGL = '' THEN
                                        ERROR('Ensure Fixed Asset No %1 has the Acquisition G/L Account', PurchLine."No.");
                                END;
                        END;
                    END;

                    /* IF PurchLine.Type = PurchLine.Type::"G/L Account" THEN BEGIN
                        BudgetGL := PurchLine."No.";
                        IF GLAcc.GET(PurchLine."No.") THEN
                            GLAcc.TESTFIELD("Vote Book Entry", TRUE);
                    END; *///todo

                    //End Checking Account in Payment Line

                    //check the votebook now
                    FirstDay := DMY2DATE(1, DATE2DMY(PurchHeader."Document Date", 2), DATE2DMY(PurchHeader."Document Date", 3));
                    CurrMonth := DATE2DMY(PurchHeader."Document Date", 2);
                    IF CurrMonth = 12 THEN BEGIN
                        LastDay := DMY2DATE(1, 1, DATE2DMY(PurchHeader."Document Date", 3) + 1);
                        LastDay := CALCDATE('-1D', LastDay);
                    END
                    ELSE BEGIN
                        CurrMonth := CurrMonth + 1;
                        LastDay := DMY2DATE(1, CurrMonth, DATE2DMY(PurchHeader."Document Date", 3));
                        LastDay := CALCDATE('-1D', LastDay);
                    END;
                    //check the summation of the budget in the database
                    BudgetAmount := 0;
                    GLBudgetEntry.RESET;
                    // GLBudgetEntry."Dimension 4 Value Code");
                    GLBudgetEntry.SETRANGE("Budget Name", BCSetup."Current Budget Code");
                    GLBudgetEntry.SETRANGE(Date, BCSetup."Current Budget Start Date", LastDay);
                    GLBudgetEntry.SETRANGE("G/L Account No.", BudgetGL);
                    //  Budget.SETRANGE(Budget."Dimension 1 Value Code",PurchLine."Shortcut Dimension 1 Code");
                    //Budget.SETRANGE(Budget."Dimension 2 Value Code",PurchLine."Shortcut Dimension 2 Code");
                    //  Budget.SETRANGE(Budget."Dimension 4 Value Code",ShortcutDimCode[4]);
                    GLBudgetEntry.CALCSUMS(Amount);
                    BudgetAmount := GLBudgetEntry.Amount;

                    //get the summation on the actuals
                    ActualsAmount := 0;
                    GLAcc.RESET;
                    GLAcc.SETRANGE("No.", BudgetGL);
                    GLAcc.SETRANGE(GLAcc."Global Dimension 1 Filter", PurchLine."Shortcut Dimension 1 Code");
                    //Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PurchLine."Shortcut Dimension 2 Code");
                    // GLAcc.SETRANGE(Actuals."Dimension 3 Value Code",ShortcutDimCode[3]);
                    //Actuals.SETRANGE(Actuals."Dimension 4 Value Code",ShortcutDimCode[4]);
                    GLAcc.SETRANGE(GLAcc."Date Filter", BCSetup."Current Budget Start Date", LastDay);
                    GLAcc.CALCFIELDS(GLAcc."Net Change");
                    ActualsAmount := GLAcc."Net Change";

                    //get the committments
                    CommitmentAmount := 0;
                    Commitments.RESET;
                    Commitments.SETCURRENTKEY(Budget, Commitments.Account, Commitments."Commitment Date");
                    //,Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                    // Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                    Commitments.SETRANGE(Commitments.Budget, BCSetup."Current Budget Code");
                    Commitments.SETRANGE(Commitments.Account, BudgetGL);
                    Commitments.SETRANGE(Commitments."Commitment Date", BCSetup."Current Budget Start Date", LastDay);
                    //Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PurchLine."Shortcut Dimension 1 Code");
                    // Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PurchLine."Shortcut Dimension 2 Code");
                    Commitments.SETRANGE(Commitments."Dimension 3 Value Code", ShortcutDimCode[3]);
                    //Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",ShortcutDimCode[4]);
                    Commitments.CALCSUMS(Commitments."Committed Amount");
                    CommitmentAmount := Commitments."Committed Amount";
                    //check if there is any budget
                    IF (BudgetAmount = 0) THEN BEGIN
                        ERROR('No Budget To Check Against');
                    END;

                    //check if the actuals plus the amount is greater then the budget amount
                    IF (PurchLine."Outstanding Amount (LCY)") > (BudgetAmount - ABS(ActualsAmount) - CommitmentAmount) THEN BEGIN
                        ERROR('The Amount On Order No %1  %2 %3  Exceeds The Budget By %4',
                        PurchLine."Document No.", PurchLine.Type, PurchLine."No.",
                          FORMAT(ABS(PurchLine."Outstanding Amount (LCY)") - (BudgetAmount - ABS(ActualsAmount) - CommitmentAmount)));
                    END
                    ELSE BEGIN
                        Commitments.RESET;
                        Commitments.INIT;
                        EntryNo += 1;
                        Commitments."Entry No" := EntryNo;
                        Commitments."Commitment Date" := PurchHeader."Document Date";
                        //Commitments."Posting Date":=PurchHeader."Document Date";
                        /*
                        IF PurchHeader.DocApprovalType=PurchHeader.DocApprovalType::Purchase THEN
                            Commitments."Document Type":=Commitments."Document Type"::"0"
                        ELSE
                            Commitments."Document Type":=Commitments."Document Type"::"1";

                        IF PurchHeader."Document Type"=PurchHeader."Document Type"::Invoice THEN
                            Commitments."Document Type":=Commitments."Document Type"::"5";
                            */
                        Commitments."Commitment No" := PurchHeader."No.";

                        //Commitments."Month Budget":=BudgetAmount;
                        //Commitments."Month Actual":=ActualsAmount;
                        Commitments.User := USERID;
                        Commitments."Committed Amount" := PurchLine."Outstanding Amount (LCY)";
                        Commitments."Commitment Date" := PurchHeader."Document Date";
                        Commitments.Account := BudgetGL;
                        Commitments."Dimension 3 Value Code" := ShortcutDimCode[3];
                        /* Commitments."Committed Time":=TIME;
                         Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                         Commitments."Shortcut Dimension 1 Code":=PurchLine."Shortcut Dimension 1 Code";
                         Commitments."Shortcut Dimension 2 Code":=PurchLine."Shortcut Dimension 2 Code";
                         Commitments."Shortcut Dimension 3 Code":=ShortcutDimCode[3];
                         Commitments."Shortcut Dimension 4 Code":=ShortcutDimCode[4];*/
                        Commitments.Budget := BCSetup."Current Budget Code";
                        Commitments."Commitment Type" := Commitments."Commitment Type"::Committed;
                        //Commitments."Vendor/Cust No.":=PurchHeader."Buy-from Vendor No.";
                        Commitments."Commitment Line No" := PurchLine."Line No.";
                        Commitments.INSERT;
                        //Tag the Purchase Line as Committed
                        //PurchLine.Committed := TRUE;//TODO
                        PurchLine.MODIFY;
                        //End Tagging PurchLines as Committed
                    END;

                UNTIL PurchLine.NEXT = 0;
            END;
            MESSAGE('Commitment entries Successfully created');
        END
        ELSE//budget control not mandatory
          BEGIN

        END;

    end;

    procedure CheckPayments(var PaymentHeader: Record "Payments Header")
    var
        PayLine: Record "Payment Line";
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 366;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
    begin

        //First Update Analysis View
        UpdateAnalysisView();

        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (PaymentHeader.Date < BCSetup."Current Budget Start Date") THEN BEGIN
                ERROR('The Current Date %1 In The Payment Voucher Does Not Fall Within Budget Dates %2 - %3', PaymentHeader.Date,
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");
            END
            ELSE IF (PaymentHeader.Date > BCSetup."Current Budget End Date") THEN BEGIN
                ERROR('The Current Date %1 In The Payment Voucher Does Not Fall Within Budget Dates %2 - %3', PaymentHeader.Date,
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");

            END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");

            //Get Commitment Lines
            /*IF Commitments.FIND('+') THEN
               EntryNo:=Commitments."Line No.";*/

            //get the lines related to the payment header
            PayLine.RESET;
            PayLine.SETRANGE(PayLine.No, PaymentHeader."No.");
            PayLine.SETRANGE(PayLine."Account Type", PayLine."Account Type"::"G/L Account");
            PayLine.SETRANGE(PayLine."Budgetary Control A/C", TRUE);
            IF PayLine.FINDFIRST THEN BEGIN
                REPEAT
                    //check the votebook now
                    FirstDay := DMY2DATE(1, DATE2DMY(PaymentHeader.Date, 2), DATE2DMY(PaymentHeader.Date, 3));
                    CurrMonth := DATE2DMY(PaymentHeader.Date, 2);
                    IF CurrMonth = 12 THEN BEGIN
                        LastDay := DMY2DATE(1, 1, DATE2DMY(PaymentHeader.Date, 3) + 1);
                        LastDay := CALCDATE('-1D', LastDay);
                    END
                    ELSE BEGIN
                        CurrMonth := CurrMonth + 1;
                        LastDay := DMY2DATE(1, CurrMonth, DATE2DMY(PaymentHeader.Date, 3));
                        LastDay := CALCDATE('-1D', LastDay);
                    END;

                    BudgetGL := PayLine."Account No.";
                    //check the summation of the budget in the database
                    BudgetAmount := 0;
                    Budget.RESET;
                    Budget.SETCURRENTKEY(Budget."Budget Name", Budget."Posting Date", Budget."G/L Account No.",
                    Budget."Dimension 1 Value Code", Budget."Dimension 2 Value Code", Budget."Dimension 3 Value Code",
                    Budget."Dimension 4 Value Code");
                    Budget.SETRANGE(Budget."Budget Name", BCSetup."Current Budget Code");
                    Budget.SETRANGE(Budget."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Budget.SETRANGE(Budget."G/L Account No.", BudgetGL);
                    //  Budget.SETRANGE(Budget."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                    Budget.SETRANGE(Budget."Dimension 2 Value Code", PayLine."Shortcut Dimension 2 Code");
                    //   Budget.SETRANGE(Budget."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                    //  Budget.SETRANGE(Budget."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                    Budget.CALCSUMS(Budget.Amount);
                    BudgetAmount := Budget.Amount;

                    //get the summation on the actuals
                    ActualsAmount := 0;
                    Actuals.RESET;
                    Actuals.SETCURRENTKEY(Actuals."Analysis View Code", Actuals."Dimension 1 Value Code",
                    Actuals."Dimension 2 Value Code", Actuals."Dimension 3 Value Code", Actuals."Dimension 4 Value Code",
                    Actuals."Posting Date", Actuals."Account No.");
                    Actuals.SETRANGE(Actuals."Analysis View Code", BCSetup."Analysis View Code");
                    Actuals.SETRANGE(Actuals."Dimension 1 Value Code", PayLine."Global Dimension 1 Code");
                    Actuals.SETRANGE(Actuals."Dimension 2 Value Code", PayLine."Shortcut Dimension 2 Code");
                    Actuals.SETRANGE(Actuals."Dimension 3 Value Code", PayLine."Shortcut Dimension 3 Code");
                    Actuals.SETRANGE(Actuals."Dimension 4 Value Code", PayLine."Shortcut Dimension 4 Code");
                    Actuals.SETRANGE(Actuals."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Actuals.SETRANGE(Actuals."Account No.", BudgetGL);
                    Actuals.CALCSUMS(Actuals.Amount);
                    ActualsAmount := Actuals.Amount;

                    //get the committments
                    CommitmentAmount := 0;
                    /*Commitments.RESET;
                    Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                    Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                    Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                    Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                    Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                    Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                       Commitments.CALCSUMS(Commitments.Amount);
                       CommitmentAmount:= Commitments.Amount;*/
                    //check if there is any budget
                    IF (BudgetAmount <= 0) THEN BEGIN
                        ERROR('No Budget To Check Against');
                    END;

                    //check if the actuals plus the amount is greater then the budget amount
                    IF (CommitmentAmount + PayLine."NetAmount LCY") > BudgetAmount THEN BEGIN
                        ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                        PayLine.No, PayLine.Type, PayLine.No,
                          FORMAT(ABS(BudgetAmount - (CommitmentAmount + ActualsAmount + PayLine."NetAmount LCY"))));
                    END;/* ELSE BEGIN
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=PaymentHeader.Date;
                                IF PaymentHeader."Payment Type"=PaymentHeader."Payment Type"::Normal THEN
                                 Commitments."Document Type":=Commitments."Document Type"::"3"
                                ELSE
                                  Commitments."Document Type":=Commitments."Document Type"::"4";
                                Commitments."Document No.":=PaymentHeader."No.";
                                Commitments.Amount:=PayLine."NetAmount LCY";
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=PaymentHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
                                Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
                                Commitments."Shortcut Dimension 2 Code":=PayLine."Shortcut Dimension 2 Code";
                                Commitments."Shortcut Dimension 3 Code":=PayLine."Shortcut Dimension 3 Code";
                                Commitments."Shortcut Dimension 4 Code":=PayLine."Shortcut Dimension 4 Code";
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.INSERT;
                                //Tag the Payment Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Payment Lines as Committed
                            END;*/

                UNTIL PayLine.NEXT = 0;
            END;
        END
        ELSE//budget control not mandatory
          BEGIN

        END;
        MESSAGE('Budgetary Checking Completed Successfully');

    end;

    procedure CheckImprest(var ImprestHeader: Record 51523025)
    var
        PayLine: Record "Imprest Lines";
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 366;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
    begin
        //First Update Analysis View
        UpdateAnalysisView();

        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ImprestHeader.Date < BCSetup."Current Budget Start Date") THEN BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3', ImprestHeader.Date,
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");
            END
            ELSE IF (ImprestHeader.Date > BCSetup."Current Budget End Date") THEN BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3', ImprestHeader.Date,
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");

            END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");

            //Get Commitment Lines
            /*IF Commitments.FIND('+') THEN
               EntryNo:=Commitments."Line No.";*/

            //get the lines related to the payment header
            PayLine.RESET;
            PayLine.SETRANGE(PayLine.No, ImprestHeader."No.");
            PayLine.SETRANGE(PayLine."Budgetary Control A/C", TRUE);
            IF PayLine.FINDFIRST THEN BEGIN
                REPEAT
                    //check the votebook now
                    FirstDay := DMY2DATE(1, DATE2DMY(ImprestHeader.Date, 2), DATE2DMY(ImprestHeader.Date, 3));
                    CurrMonth := DATE2DMY(ImprestHeader.Date, 2);
                    IF CurrMonth = 12 THEN BEGIN
                        LastDay := DMY2DATE(1, 1, DATE2DMY(ImprestHeader.Date, 3) + 1);
                        LastDay := CALCDATE('-1D', LastDay);
                    END
                    ELSE BEGIN
                        CurrMonth := CurrMonth + 1;
                        LastDay := DMY2DATE(1, CurrMonth, DATE2DMY(ImprestHeader.Date, 3));
                        LastDay := CALCDATE('-1D', LastDay);
                    END;

                    //The GL Account
                    BudgetGL := PayLine."Account No";

                    //check the summation of the budget in the database
                    BudgetAmount := 0;
                    Budget.RESET;
                    Budget.SETCURRENTKEY(Budget."Budget Name", Budget."Posting Date", Budget."G/L Account No.",
                    Budget."Dimension 1 Value Code", Budget."Dimension 2 Value Code", Budget."Dimension 3 Value Code",
                    Budget."Dimension 4 Value Code");
                    Budget.SETRANGE(Budget."Budget Name", BCSetup."Current Budget Code");
                    Budget.SETRANGE(Budget."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Budget.SETRANGE(Budget."G/L Account No.", BudgetGL);
                    //  Budget.SETRANGE(Budget."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                    Budget.SETRANGE(Budget."Dimension 2 Value Code", PayLine."Shortcut Dimension 2 Code");
                    //  Budget.SETRANGE(Budget."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                    //   Budget.SETRANGE(Budget."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                    Budget.CALCSUMS(Budget.Amount);
                    BudgetAmount := Budget.Amount;

                    //get the summation on the actuals
                    ActualsAmount := 0;
                    Actuals.RESET;
                    Actuals.SETCURRENTKEY(Actuals."Analysis View Code", Actuals."Dimension 1 Value Code",
                    Actuals."Dimension 2 Value Code", Actuals."Dimension 3 Value Code", Actuals."Dimension 4 Value Code",
                    Actuals."Posting Date", Actuals."Account No.");
                    Actuals.SETRANGE(Actuals."Analysis View Code", BCSetup."Analysis View Code");
                    Actuals.SETRANGE(Actuals."Dimension 1 Value Code", PayLine."Global Dimension 1 Code");
                    Actuals.SETRANGE(Actuals."Dimension 2 Value Code", PayLine."Shortcut Dimension 2 Code");
                    Actuals.SETRANGE(Actuals."Dimension 3 Value Code", PayLine."Shortcut Dimension 3 Code");
                    Actuals.SETRANGE(Actuals."Dimension 4 Value Code", PayLine."Shortcut Dimension 4 Code");
                    Actuals.SETRANGE(Actuals."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Actuals.SETRANGE(Actuals."Account No.", BudgetGL);
                    Actuals.CALCSUMS(Actuals.Amount);
                    ActualsAmount := Actuals.Amount;

                    //get the committments
                    CommitmentAmount := 0;
                    /*Commitments.RESET;
                    Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                    Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                    Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                    Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                    Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                    Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                       Commitments.CALCSUMS(Commitments.Amount);
                       CommitmentAmount:= Commitments.Amount;*/
                    //check if there is any budget
                    IF (BudgetAmount <= 0) THEN BEGIN
                        ERROR('No Budget To Check Against');
                    END;

                    //check if the actuals plus the amount is greater then the budget amount
                    IF (CommitmentAmount + PayLine."Amount LCY") > BudgetAmount THEN BEGIN
                        ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                        PayLine.No, 'Imprest', PayLine.No,
                          FORMAT(ABS(BudgetAmount - (CommitmentAmount + ActualsAmount + PayLine."Amount LCY"))));
                    END;/* ELSE BEGIN
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ImprestHeader.Date;
                                Commitments."Document Type":=Commitments."Document Type"::"2";
                                Commitments."Document No.":=ImprestHeader."No.";
                                Commitments.Amount:=PayLine."Amount LCY";
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ImprestHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
                                Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments."Shortcut Dimension 1 Code":=PayLine."Global Dimension 1 Code";
                                Commitments."Shortcut Dimension 2 Code":=PayLine."Shortcut Dimension 2 Code";
                                Commitments."Shortcut Dimension 3 Code":=PayLine."Shortcut Dimension 3 Code";
                                Commitments."Shortcut Dimension 4 Code":=PayLine."Shortcut Dimension 4 Code";
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.Type:=ImprestHeader."Account Type";
                                Commitments."Vendor/Cust No.":=ImprestHeader."Account No.";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;
                            */
                UNTIL PayLine.NEXT = 0;
            END;
        END
        ELSE//budget control not mandatory
          BEGIN

        END;
        MESSAGE('Budgetary Checking Completed Successfully');

    end;

    procedure ReverseEntries(DocumentType: Option LPO,Requisition,Imprest,"Payment Voucher",PettyCash; DocNo: Code[20])
    var
        EntryNo: Integer;
        Commitments: Record 51523125;
        CommittedLines: Record 51523125;
    begin
        //Get Commitment Lines
        Commitments.RESET;
        IF Commitments.FIND('+') THEN
            EntryNo := Commitments."Entry No";

        CommittedLines.RESET;
        CommittedLines.SETRANGE(CommittedLines."Commitment No", DocNo);
        CommittedLines.SETRANGE("Commitment Type", CommittedLines."Commitment Type"::Committed);
        CommittedLines.SETRANGE(CommittedLines.Reversed, FALSE);
        IF CommittedLines.FINDFIRST THEN BEGIN
            REPEAT
                Commitments.RESET;
                Commitments.INIT;
                EntryNo += 1;
                Commitments := CommittedLines;
                Commitments."Entry No" := EntryNo;
                Commitments."Commitment Date" := TODAY;
                Commitments."Committed Amount" := -Commitments."Committed Amount";
                Commitments."Commitment Type" := Commitments."Commitment Type"::Reversal;

                Commitments.INSERT;
                CommittedLines.Reversed := TRUE;
                CommittedLines.MODIFY;
            UNTIL CommittedLines.NEXT = 0;
        END;
    end;

    procedure CheckFundsAvailability(Payments: Record "Payments Header")
    var
        BankAcc: Record 270;
        "Current Source A/C Bal.": Decimal;
    begin
        //get the source account balance from the database table
        BankAcc.RESET;
        BankAcc.SETRANGE(BankAcc."No.", Payments."Paying Bank Account");
        //BankAcc.SETRANGE(BankAcc."Bank Type", BankAcc."Bank Type"::"Petty Cash");//TODO
        IF BankAcc.FINDFIRST THEN BEGIN
            BankAcc.CALCFIELDS(BankAcc."Balance (LCY)");
            "Current Source A/C Bal." := BankAcc."Balance (LCY)";
            IF ("Current Source A/C Bal." - Payments."Total Net Amount") < 0 THEN BEGIN
                ERROR('The transaction will result in a negative balance in the BANK ACCOUNT. %1:%2', BankAcc."No.",
                BankAcc.Name);
            END;
        END;
    end;

    procedure UpdateAnalysisView()
    var
        UpdateAnalysisView: Codeunit 410;
        BudgetaryControl: Record "Budgetary Control Setup";
        AnalysisView: Record 363;
    begin
        //Update Budget Lines
        IF BudgetaryControl.GET THEN BEGIN
            /* IF BudgetaryControl."Analysis View Code" <> '' THEN BEGIN
                AnalysisView.RESET;
                AnalysisView.SETRANGE(AnalysisView.Code, BudgetaryControl."Analysis View Code");
                IF AnalysisView.FIND('-') THEN
                    UpdateAnalysisView.UpdateAnalysisView_Budget(AnalysisView);
            END *///TODO
        END;
    end;

    procedure UpdateDim(DimCode: Code[20]; DimValueCode: Code[20])
    begin
        /*IF DimCode = '' THEN
          EXIT;
        WITH GLBudgetDim DO BEGIN
          IF GET(Rec."Entry No.",DimCode) THEN
            DELETE;
          IF DimValueCode <> '' THEN BEGIN
            INIT;
            "Entry No." := Rec."Entry No.";
            "Dimension Code" := DimCode;
            "Dimension Value Code" := DimValueCode;
            INSERT;
          END;
        END; */

    end;

    procedure CheckIfBlocked(BudgetName: Code[20])
    var
        GLBudgetName: Record 95;
    begin
        GLBudgetName.GET(BudgetName);
        GLBudgetName.TESTFIELD(Blocked, FALSE);
    end;

    procedure CheckSRN(var ReqHeader: Record 51523004)
    var
        SRNLine: Record "Store Requistion Lines";
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 366;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
    begin
        //First Update Analysis View
        UpdateAnalysisView();

        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ReqHeader."Request date" < BCSetup."Current Budget Start Date") THEN BEGIN
                ERROR('The Current Date %1 for the SRN Does Not Fall Within Budget Dates %2 - %3', ReqHeader."Request date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");
            END
            ELSE IF (ReqHeader."Request date" > BCSetup."Current Budget End Date") THEN BEGIN
                ERROR('The Current Date %1 for the SRN Does Not Fall Within Budget Dates %2 - %3', ReqHeader."Request date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");

            END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");

            //Get Commitment Lines
            /*IF Commitments.FIND('+') THEN
               EntryNo:=Commitments."Line No.";*/

            //get the lines related to the payment header
            SRNLine.RESET;
            SRNLine.SETRANGE(SRNLine."Requistion No", ReqHeader."No.");
            // SRNLine.SETRANGE(SRNLine."Budgetary Control A/C",TRUE);
            IF SRNLine.FINDFIRST THEN BEGIN
                REPEAT
                    //check the votebook now
                    FirstDay := DMY2DATE(1, DATE2DMY(ReqHeader."Request date", 2), DATE2DMY(ReqHeader."Request date", 3));
                    CurrMonth := DATE2DMY(ReqHeader."Request date", 2);
                    IF CurrMonth = 12 THEN BEGIN
                        LastDay := DMY2DATE(1, 1, DATE2DMY(ReqHeader."Request date", 3) + 1);
                        LastDay := CALCDATE('-1D', LastDay);
                    END
                    ELSE BEGIN
                        CurrMonth := CurrMonth + 1;
                        LastDay := DMY2DATE(1, CurrMonth, DATE2DMY(ReqHeader."Request date", 3));
                        LastDay := CALCDATE('-1D', LastDay);
                    END;

                    //The GL Account
                    //  if SRNLine.Type=SRNLine.Type::item then
                    /* IF Item.GET(SRNLine."No.") THEN BEGIN
                        Item.TESTFIELD(Item."Item G/L Budget Account");
                        BudgetGL := Item."Item G/L Budget Account";
                    END; *///TODO

                    //check the summation of the budget in the database
                    BudgetAmount := 0;
                    Budget.RESET;
                    Budget.SETCURRENTKEY(Budget."Budget Name", Budget."Posting Date", Budget."G/L Account No.",
                    Budget."Dimension 1 Value Code", Budget."Dimension 2 Value Code", Budget."Dimension 3 Value Code",
                    Budget."Dimension 4 Value Code");
                    Budget.SETRANGE(Budget."Budget Name", BCSetup."Current Budget Code");
                    Budget.SETRANGE(Budget."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Budget.SETRANGE(Budget."G/L Account No.", BudgetGL);
                    //  Budget.SETRANGE(Budget."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                    Budget.SETRANGE(Budget."Dimension 2 Value Code", SRNLine."Shortcut Dimension 2 Code");
                    //  Budget.SETRANGE(Budget."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                    //   Budget.SETRANGE(Budget."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                    Budget.CALCSUMS(Budget.Amount);
                    BudgetAmount := Budget.Amount;

                    //get the summation on the actuals
                    ActualsAmount := 0;
                    Actuals.RESET;
                    Actuals.SETCURRENTKEY(Actuals."Analysis View Code", Actuals."Dimension 1 Value Code",
                    Actuals."Dimension 2 Value Code", Actuals."Dimension 3 Value Code", Actuals."Dimension 4 Value Code",
                    Actuals."Posting Date", Actuals."Account No.");
                    Actuals.SETRANGE(Actuals."Analysis View Code", BCSetup."Analysis View Code");
                    Actuals.SETRANGE(Actuals."Dimension 1 Value Code", SRNLine."Shortcut Dimension 1 Code");
                    Actuals.SETRANGE(Actuals."Dimension 2 Value Code", SRNLine."Shortcut Dimension 2 Code");
                    // Actuals.SETRANGE(Actuals."Dimension 3 Value Code",SRNLine."Shortcut Dimension 3 Code");
                    // Actuals.SETRANGE(Actuals."Dimension 4 Value Code",SRNLine."Shortcut Dimension 4 Code");
                    Actuals.SETRANGE(Actuals."Posting Date", BCSetup."Current Budget Start Date", LastDay);
                    Actuals.SETRANGE(Actuals."Account No.", BudgetGL);
                    Actuals.CALCSUMS(Actuals.Amount);
                    ActualsAmount := Actuals.Amount;

                    //get the committments
                    CommitmentAmount := 0;
                    /*Commitments.RESET;
                    Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                    Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                    Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                    Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                    Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                    Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                  //  Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",SRNLine."Global Dimension 1 Code");
                    Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",SRNLine."Shortcut Dimension 2 Code");
                   // Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                   // Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                       Commitments.CALCSUMS(Commitments.Amount);
                       CommitmentAmount:= Commitments.Amount;*/
                    //check if there is any budget
                    IF (BudgetAmount <= 0) THEN BEGIN
                        ERROR('No Budget To Check Against');
                    END;

                    //check if the actuals plus the amount is greater then the budget amount
                    IF (CommitmentAmount + SRNLine."Line Amount") > BudgetAmount THEN BEGIN
                        ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                        SRNLine."Requistion No", 'SRN', SRNLine."No.",
                          FORMAT(ABS(BudgetAmount - (CommitmentAmount + ActualsAmount + SRNLine."Line Amount"))));
                    END;/* ELSE BEGIN
        
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ReqHeader."Request date";
                                Commitments."Document Type":=Commitments."Document Type"::"1";
                                Commitments."Document No.":=ReqHeader."No.";
                                Commitments.Amount:=SRNLine."Line Amount";
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ReqHeader."Request date";
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
                                Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments."Shortcut Dimension 1 Code":=SRNLine."Shortcut Dimension 1 Code";
                                Commitments."Shortcut Dimension 2 Code":=SRNLine."Shortcut Dimension 2 Code";
                                Commitments."Shortcut Dimension 3 Code":=SRNLine."Shortcut Dimension 3 Code";
                                Commitments."Shortcut Dimension 4 Code":=SRNLine."Shortcut Dimension 4 Code";
                                Commitments.Budget:=BCSetup."Current Budget Code";
                               // Commitments.Type:=Commitments.Type::item;
                                Commitments."Vendor/Cust No.":=SRNLine."Requistion No";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  SRNLine.Committed:=TRUE;
                                  SRNLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;*/

                UNTIL SRNLine.NEXT = 0;
            END;
        END
        ELSE//budget control not mandatory
          BEGIN

        END;
        MESSAGE('Budgetary Checking Completed Successfully');

    end;

    procedure CheckStaffClaim()
    var
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 96;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
        GLAccount: Record 15;
    begin
        /*
        //UpdateAnalysisView();
        
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ImprestHeader.Date< BCSetup."Current Budget Start Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
              END
            ELSE IF (ImprestHeader.Date>BCSetup."Current Budget End Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
        
              END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
        
            //Get Commitment Lines
             IF Commitments.FIND('+') THEN
                EntryNo:=Commitments."Line No.";
        
            //get the lines related to the payment header
              PayLine.RESET;
              PayLine.SETRANGE(PayLine.No,ImprestHeader."No.");
              PayLine.SETRANGE(PayLine."Budgetary Control A/C",TRUE);
              IF PayLine.FINDFIRST THEN
                BEGIN
                  REPEAT
                               //check the votebook now
                               FirstDay:=DMY2DATE(1,DATE2DMY(ImprestHeader.Date,2),DATE2DMY(ImprestHeader.Date,3));
                               CurrMonth:=DATE2DMY(ImprestHeader.Date,2);
                               IF CurrMonth=12 THEN
                                BEGIN
                                  LastDay:=DMY2DATE(1,1,DATE2DMY(ImprestHeader.Date,3) +1);
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END
                               ELSE
                                BEGIN
                                  CurrMonth:=CurrMonth +1;
                                  LastDay:=DMY2DATE(1,CurrMonth,DATE2DMY(ImprestHeader.Date,3));
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END;
        
                               //If Budget is annual then change the Last day
                               IF BCSetup."Budget Check Criteria"=BCSetup."Budget Check Criteria"::"Whole Year" THEN
                                   LastDay:=BCSetup."Current Budget End Date";
        
                               //The GL Account
                                BudgetGL:=PayLine."Account No:";
        
                               //check the summation of the budget in the database
                               BudgetAmount:=0;
                               Budget.RESET;
                               Budget.SETRANGE(Budget."Budget Name",BCSetup."Current Budget Code");
                               Budget.SETFILTER(Budget.Date,'%1..%2',BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
                               Budget.SETRANGE(Budget."G/L Account No.",BudgetGL);
                               Budget.SETRANGE(Budget."Global Dimension 1 Code",PayLine."Global Dimension 1 Code");
                              // IF PurchHeader."Purchase Type"<>PurchHeader."Purchase Type"::"2" THEN
                               Budget.SETRANGE(Budget."Global Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                               Budget.SETRANGE(Budget."Budget Dimension 1 Code",PayLine."Shortcut Dimension 3 Code");
                               Budget.SETRANGE(Budget."Budget Dimension 2 Code",PayLine."Shortcut Dimension 4 Code");
                                 IF Budget.FIND('-') THEN BEGIN
                                 REPEAT
                                  BudgetAmount:=BudgetAmount+Budget.Amount;
                                 UNTIL Budget.NEXT=0;
                                 END;
        
                         {
                          //get the summation on the actuals
                          //Separate Analysis View and G/L Entry
                            IF BCSetup."Actual Source"=BCSetup."Actual Source"::"Analysis View Entry" THEN BEGIN
                            ActualsAmount:=0;
                            Actuals.RESET;
                            Actuals.SETCURRENTKEY(Actuals."Analysis View Code",Actuals."Dimension 1 Value Code",
                            Actuals."Dimension 2 Value Code",Actuals."Dimension 3 Value Code",Actuals."Dimension 4 Value Code",
                            Actuals."Posting Date",Actuals."G/L Account No.");
                            Actuals.SETRANGE(Actuals."Analysis View Code",BCSetup."Analysis View Code");
                            Actuals.SETRANGE(Actuals."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                            Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                            Actuals.SETRANGE(Actuals."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                            Actuals.SETRANGE(Actuals."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                            Actuals.SETRANGE(Actuals."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Actuals.SETRANGE(Actuals."G/L Account No.",BudgetGL);
                               Actuals.CALCSUMS(Actuals.Amount);
                               ActualsAmount:= Actuals.Amount;
                            END ELSE BEGIN
                                GLAccount.RESET;
                                GLAccount.SETRANGE(GLAccount."No.",BudgetGL);
                                GLAccount.SETRANGE(GLAccount."Date Filter",BCSetup."Current Budget Start Date",LastDay);
                                IF PayLine."Global Dimension 1 Code" <> '' THEN
                                  GLAccount.SETRANGE(GLAccount."Global Dimension 1 Filter",PayLine."Global Dimension 1 Code");
                                IF PayLine."Shortcut Dimension 2 Code" <> '' THEN
                                  GLAccount.SETRANGE(GLAccount."Global Dimension 2 Filter",PayLine."Shortcut Dimension 2 Code");
                                IF GLAccount.FIND('-') THEN BEGIN
                                 GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                                 ActualsAmount:=GLAccount."Net Change";
                                END;
                            END;
                             }
        
                          //get the committments
                            CommitmentAmount:=0;
                            Commitments.RESET;
                            Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                            Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                            Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                            Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                            Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                            Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                            //Commitments.SETRANGE(Commitments.Reverse,FALSE);
                               Commitments.CALCSUMS(Commitments.Amount);
                               CommitmentAmount:= Commitments.Amount;
        
                           //check if there is any budget
                           IF (BudgetAmount<=0) AND NOT (BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('No Budget To Check Against');
                           END ELSE BEGIN
                            IF (BudgetAmount<=0) THEN BEGIN
                             IF NOT CONFIRM(Text0003,TRUE) THEN BEGIN
                                ERROR('Budgetary Checking Process Aborted');
                             END;
                            END;
                           END;
        
                           //check if the actuals plus the amount is greater then the budget amount
                           IF ((CommitmentAmount + PayLine."Amount LCY"+ActualsAmount)>BudgetAmount )
                           AND NOT ( BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                              PayLine.No,'Staff Claim' ,PayLine.No,
                                FORMAT(ABS(BudgetAmount-(CommitmentAmount + PayLine."Amount LCY"))));
                            END ELSE BEGIN
                            //ADD A CONFIRMATION TO ALLOW USER TO DECIDE WHETHER TO CONTINUE
                                IF ((CommitmentAmount + PayLine."Amount LCY"+ ActualsAmount)>BudgetAmount) THEN BEGIN
                                    IF NOT CONFIRM(Text0001+
                                    FORMAT(ABS(BudgetAmount-(CommitmentAmount + ActualsAmount+PayLine."Amount LCY")))
                                    +Text0002,TRUE) THEN BEGIN
                                       ERROR('Budgetary Checking Process Aborted');
                                    END;
                                END;
        
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ImprestHeader.Date;
                                Commitments."Document Type":=Commitments."Document Type"::"6";
                                Commitments."Document No.":=ImprestHeader."No.";
                                Commitments.Amount:=PayLine."Amount LCY";
                                Commitments.Description := PayLine.Purpose;
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ImprestHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
                               // Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments.VALIDATE("Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                                Commitments.VALIDATE("Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                                Commitments.VALIDATE("Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                                Commitments.VALIDATE("Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.Type:=ImprestHeader."Account Type";
                                Commitments."Vendor/Cust No.":=ImprestHeader."Account No.";
        //                        Commitments."Budget Check Criteria":=BCSetup."Budget Check Criteria";
        //                        Commitments."Actual Source":=BCSetup."Actual Source";
                                Commitments."Document Line No." := PayLine."Line No.";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;
        
                  UNTIL PayLine.NEXT=0;
                END;
          END
        ELSE//budget control not mandatory
          BEGIN
        
          END;
        MESSAGE('Budgetary Checking Completed Successfully');
        
        
        
        
        
        
        {*********************************************************
        //First Update Analysis View
        UpdateAnalysisView();
        
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ImprestHeader.Date< BCSetup."Current Budget Start Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
              END
            ELSE IF (ImprestHeader.Date>BCSetup."Current Budget End Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
        
              END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
        
            //Get Commitment Lines
             IF Commitments.FIND('+') THEN
                EntryNo:=Commitments."Line No.";
        
            //get the lines related to the payment header
              PayLine.RESET;
              PayLine.SETRANGE(PayLine.No,ImprestHeader."No.");
              PayLine.SETRANGE(PayLine."Budgetary Control A/C",TRUE);
              IF PayLine.FINDFIRST THEN
                BEGIN
                  REPEAT
                               //check the votebook now
                               FirstDay:=DMY2DATE(1,DATE2DMY(ImprestHeader.Date,2),DATE2DMY(ImprestHeader.Date,3));
                               CurrMonth:=DATE2DMY(ImprestHeader.Date,2);
                               IF CurrMonth=12 THEN
                                BEGIN
                                  LastDay:=DMY2DATE(1,1,DATE2DMY(ImprestHeader.Date,3) +1);
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END
                               ELSE
                                BEGIN
                                  CurrMonth:=CurrMonth +1;
                                  LastDay:=DMY2DATE(1,CurrMonth,DATE2DMY(ImprestHeader.Date,3));
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END;
        
                               //The GL Account
                                BudgetGL:=PayLine."Account No:";
        
                               //check the summation of the budget in the database
                               BudgetAmount:=0;
                               Budget.RESET;
                               Budget.SETCURRENTKEY(Budget."Budget Name",Budget."Posting Date",Budget."G/L Account No.",
                               Budget."Dimension 1 Value Code",Budget."Dimension 2 Value Code",Budget."Dimension 3 Value Code",
                               Budget."Dimension 4 Value Code");
                               Budget.SETRANGE(Budget."Budget Name",BCSetup."Current Budget Code");
                               Budget.SETRANGE(Budget."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                               Budget.SETRANGE(Budget."G/L Account No.",BudgetGL);
                               Budget.SETRANGE(Budget."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                               Budget.SETRANGE(Budget."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                               Budget.SETRANGE(Budget."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                               Budget.SETRANGE(Budget."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                                   Budget.CALCSUMS(Budget.Amount);
                                   BudgetAmount:= Budget.Amount;
        
                          //get the summation on the actuals
                            ActualsAmount:=0;
                            Actuals.RESET;
                            Actuals.SETCURRENTKEY(Actuals."Analysis View Code",Actuals."Dimension 1 Value Code",
                            Actuals."Dimension 2 Value Code",Actuals."Dimension 3 Value Code",Actuals."Dimension 4 Value Code",
                            Actuals."Posting Date",Actuals."G/L Account No.");
                            Actuals.SETRANGE(Actuals."Analysis View Code",BCSetup."Analysis View Code");
                            Actuals.SETRANGE(Actuals."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                            Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                            Actuals.SETRANGE(Actuals."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                            Actuals.SETRANGE(Actuals."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                            Actuals.SETRANGE(Actuals."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Actuals.SETRANGE(Actuals."G/L Account No.",BudgetGL);
                               Actuals.CALCSUMS(Actuals.Amount);
                               ActualsAmount:= Actuals.Amount;
        
                          //get the committments
                            CommitmentAmount:=0;
                            Commitments.RESET;
                            Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                            Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                            Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                            Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                            Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                            Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                            Commitments.setrange(Commitments.Reverse,false);
                               Commitments.CALCSUMS(Commitments.Amount);
                               CommitmentAmount:= Commitments.Amount;
        
                           //check if there is any budget
                           IF (BudgetAmount<=0) AND NOT (BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('No Budget To Check Against');
                           END ELSE BEGIN
                            IF (BudgetAmount<=0) THEN BEGIN
                             IF NOT CONFIRM(Text0003,TRUE) THEN BEGIN
                                ERROR('Budgetary Checking Process Aborted');
                             END;
                            END;
                           END;
        
                           //check if the actuals plus the amount is greater then the budget amount
                           IF ((CommitmentAmount + PayLine."Amount LCY"+ActualsAmount)>BudgetAmount )
                           AND NOT ( BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                              PayLine.No,'Staff Imprest' ,PayLine.No,
                                FORMAT(ABS(BudgetAmount-(CommitmentAmount + PayLine."Amount LCY"))));
                            END ELSE BEGIN
                            //ADD A CONFIRMATION TO ALLOW USER TO DECIDE WHETHER TO CONTINUE
                                IF ((CommitmentAmount + PayLine."Amount LCY"+ ActualsAmount)>BudgetAmount) THEN BEGIN
                                    IF NOT CONFIRM(Text0001+
                                    FORMAT(ABS(BudgetAmount-(CommitmentAmount + ActualsAmount+PayLine."Amount LCY")))
                                    +Text0002,TRUE) THEN BEGIN
                                       ERROR('Budgetary Checking Process Aborted');
                                    END;
                                END;
        
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ImprestHeader.Date;
                                Commitments."Document Type":=Commitments."Document Type"::StaffClaim;
                                Commitments."Document No.":=ImprestHeader."No.";
                                Commitments.Amount:=PayLine."Amount LCY";
                                commitments.description := payline.purpose;
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ImprestHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
        //                        Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments.validate("Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code";
                                Commitments.validate("Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code";
                                Commitments.validate("Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code";
                                Commitments.validate("Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code";
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.Type:=ImprestHeader."Account Type";
                                Commitments."Vendor/Cust No.":=ImprestHeader."Account No.";
                                Commitments."Document Line No." := PayLine."Line No.";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;
        
                  UNTIL PayLine.NEXT=0;
                END;
          END
        ELSE//budget control not mandatory
          BEGIN
        
          END;
        MESSAGE('Budgetary Checking Completed Successfully');
        ***************************************}
        */

    end;

    procedure CheckStaffAdvance()
    var
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 96;
        BudgetAmount: Decimal;
        Actuals: Record 96;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
        GLAccount: Record 15;
    begin
        /*
        //First Update Analysis View
        //UpdateAnalysisView();
        
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ImprestHeader.Date< BCSetup."Current Budget Start Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
              END
            ELSE IF (ImprestHeader.Date>BCSetup."Current Budget End Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
        
              END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
        
            //Get Commitment Lines
             IF Commitments.FIND('+') THEN
                EntryNo:=Commitments."Line No.";
        
            //get the lines related to the payment header
              PayLine.RESET;
              PayLine.SETRANGE(PayLine.No,ImprestHeader."No.");
              PayLine.SETRANGE(PayLine."Budgetary Control A/C",TRUE);
              IF PayLine.FINDFIRST THEN
                BEGIN
                  REPEAT
                               //check the votebook now
                               FirstDay:=DMY2DATE(1,DATE2DMY(ImprestHeader.Date,2),DATE2DMY(ImprestHeader.Date,3));
                               CurrMonth:=DATE2DMY(ImprestHeader.Date,2);
                               IF CurrMonth=12 THEN
                                BEGIN
                                  LastDay:=DMY2DATE(1,1,DATE2DMY(ImprestHeader.Date,3) +1);
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END
                               ELSE
                                BEGIN
                                  CurrMonth:=CurrMonth +1;
                                  LastDay:=DMY2DATE(1,CurrMonth,DATE2DMY(ImprestHeader.Date,3));
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END;
        
                               //If Budget is annual then change the Last day
                               IF BCSetup."Budget Check Criteria"=BCSetup."Budget Check Criteria"::"Whole Year" THEN
                                   LastDay:=BCSetup."Current Budget End Date";
        
                               //The GL Account
                                BudgetGL:=PayLine."Account No:";
        
                               //check the summation of the budget in the database
                               BudgetAmount:=0;
                               Budget.RESET;
                               Budget.SETRANGE(Budget."Budget Name",BCSetup."Current Budget Code");
                               Budget.SETFILTER(Budget.Date,'%1..%2',BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
                               Budget.SETRANGE(Budget."G/L Account No.",BudgetGL);
                               Budget.SETRANGE(Budget."Global Dimension 1 Code",PayLine."Global Dimension 1 Code");
                              // IF PurchHeader."Purchase Type"<>PurchHeader."Purchase Type"::"2" THEN
                               Budget.SETRANGE(Budget."Global Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                               Budget.SETRANGE(Budget."Budget Dimension 1 Code",PayLine."Shortcut Dimension 3 Code");
                               Budget.SETRANGE(Budget."Budget Dimension 2 Code",PayLine."Shortcut Dimension 4 Code");
                                 IF Budget.FIND('-') THEN BEGIN
                                 REPEAT
                                  BudgetAmount:=BudgetAmount+Budget.Amount;
                                 UNTIL Budget.NEXT=0;
                                 END;
        
        {
                          //get the summation on the actuals
                          //Separate Analysis View and G/L Entry
                            IF BCSetup."Actual Source"=BCSetup."Actual Source"::"Analysis View Entry" THEN BEGIN
                            ActualsAmount:=0;
                            Actuals.RESET;
                            Actuals.SETCURRENTKEY(Actuals."Analysis View Code",Actuals."Dimension 1 Value Code",
                            Actuals."Dimension 2 Value Code",Actuals."Dimension 3 Value Code",Actuals."Dimension 4 Value Code",
                            Actuals."Posting Date",Actuals."G/L Account No.");
                            Actuals.SETRANGE(Actuals."Analysis View Code",BCSetup."Analysis View Code");
                            Actuals.SETRANGE(Actuals."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                            Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                            Actuals.SETRANGE(Actuals."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                            Actuals.SETRANGE(Actuals."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                            Actuals.SETRANGE(Actuals."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Actuals.SETRANGE(Actuals."G/L Account No.",BudgetGL);
                               Actuals.CALCSUMS(Actuals.Amount);
                               ActualsAmount:= Actuals.Amount;
                            END ELSE BEGIN
                                GLAccount.RESET;
                                GLAccount.SETRANGE(GLAccount."No.",BudgetGL);
                                GLAccount.SETRANGE(GLAccount."Date Filter",BCSetup."Current Budget Start Date",LastDay);
                                IF PayLine."Global Dimension 1 Code" <> '' THEN
                                  GLAccount.SETRANGE(GLAccount."Global Dimension 1 Filter",PayLine."Global Dimension 1 Code");
                                IF PayLine."Shortcut Dimension 2 Code" <> '' THEN
                                  GLAccount.SETRANGE(GLAccount."Global Dimension 2 Filter",PayLine."Shortcut Dimension 2 Code");
                                IF GLAccount.FIND('-') THEN BEGIN
                                 GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                                 ActualsAmount:=GLAccount."Net Change";
                                END;
                            END;
        
        }
                          //get the committments
                            CommitmentAmount:=0;
                            Commitments.RESET;
                            Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                            Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                            Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                            Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                            Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                            Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                           // Commitments.SETRANGE(Commitments.Reverse,FALSE);
                               Commitments.CALCSUMS(Commitments.Amount);
                               CommitmentAmount:= Commitments.Amount;
        
                           //check if there is any budget
                           IF (BudgetAmount<=0) AND NOT (BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('No Budget To Check Against');
                           END ELSE BEGIN
                            IF (BudgetAmount<=0) THEN BEGIN
                             IF NOT CONFIRM(Text0003,TRUE) THEN BEGIN
                                ERROR('Budgetary Checking Process Aborted');
                             END;
                            END;
                           END;
        
                           //check if the actuals plus the amount is greater then the budget amount
                           IF ((CommitmentAmount + PayLine."Amount LCY"+ActualsAmount)>BudgetAmount )
                           AND NOT ( BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                              PayLine.No,'Staff Imprest' ,PayLine.No,
                                FORMAT(ABS(BudgetAmount-(CommitmentAmount + PayLine."Amount LCY"))));
                            END ELSE BEGIN
                            //ADD A CONFIRMATION TO ALLOW USER TO DECIDE WHETHER TO CONTINUE
                                IF ((CommitmentAmount + PayLine."Amount LCY"+ ActualsAmount)>BudgetAmount) THEN BEGIN
                                    IF NOT CONFIRM(Text0001+
                                    FORMAT(ABS(BudgetAmount-(CommitmentAmount + ActualsAmount+PayLine."Amount LCY")))
                                    +Text0002,TRUE) THEN BEGIN
                                       ERROR('Budgetary Checking Process Aborted');
                                    END;
                                END;
        
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ImprestHeader.Date;
                                Commitments."Document Type":=Commitments."Document Type"::"7";
                                Commitments."Document No.":=ImprestHeader."No.";
                                Commitments.Amount:=PayLine."Amount LCY";
                                Commitments.Description := PayLine.Purpose;
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ImprestHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
                             //   Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments.VALIDATE("Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                                Commitments.VALIDATE("Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                                Commitments.VALIDATE("Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                                Commitments.VALIDATE("Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.Type:=ImprestHeader."Account Type";
                                Commitments."Vendor/Cust No.":=ImprestHeader."Account No.";
        //                        Commitments."Budget Check Criteria":=BCSetup."Budget Check Criteria";
        //                        Commitments."Actual Source":=BCSetup."Actual Source";
                                Commitments."Document Line No." := PayLine."Line No.";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;
        
                  UNTIL PayLine.NEXT=0;
                END;
          END
        ELSE//budget control not mandatory
          BEGIN
        
          END;
        MESSAGE('Budgetary Checking Completed Successfully');
        
        
        
        {********************
        //First Update Analysis View
        UpdateAnalysisView();
        
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (ImprestHeader.Date< BCSetup."Current Budget Start Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
              END
            ELSE IF (ImprestHeader.Date>BCSetup."Current Budget End Date") THEN
              BEGIN
                ERROR('The Current Date %1 for the Imprest Does Not Fall Within Budget Dates %2 - %3',ImprestHeader.Date,
                BCSetup."Current Budget Start Date",BCSetup."Current Budget End Date");
        
              END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
        
            //Get Commitment Lines
             IF Commitments.FIND('+') THEN
                EntryNo:=Commitments."Line No.";
        
            //get the lines related to the payment header
              PayLine.RESET;
              PayLine.SETRANGE(PayLine.No,ImprestHeader."No.");
              PayLine.SETRANGE(PayLine."Budgetary Control A/C",TRUE);
              IF PayLine.FINDFIRST THEN
                BEGIN
                  REPEAT
                               //check the votebook now
                               FirstDay:=DMY2DATE(1,DATE2DMY(ImprestHeader.Date,2),DATE2DMY(ImprestHeader.Date,3));
                               CurrMonth:=DATE2DMY(ImprestHeader.Date,2);
                               IF CurrMonth=12 THEN
                                BEGIN
                                  LastDay:=DMY2DATE(1,1,DATE2DMY(ImprestHeader.Date,3) +1);
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END
                               ELSE
                                BEGIN
                                  CurrMonth:=CurrMonth +1;
                                  LastDay:=DMY2DATE(1,CurrMonth,DATE2DMY(ImprestHeader.Date,3));
                                  LastDay:=CALCDATE('-1D',LastDay);
                                END;
        
                               //The GL Account
                                BudgetGL:=PayLine."Account No:";
        
                               //check the summation of the budget in the database
                               BudgetAmount:=0;
                               Budget.RESET;
                               Budget.SETCURRENTKEY(Budget."Budget Name",Budget."Posting Date",Budget."G/L Account No.",
                               Budget."Dimension 1 Value Code",Budget."Dimension 2 Value Code",Budget."Dimension 3 Value Code",
                               Budget."Dimension 4 Value Code");
                               Budget.SETRANGE(Budget."Budget Name",BCSetup."Current Budget Code");
                               Budget.SETRANGE(Budget."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                               Budget.SETRANGE(Budget."G/L Account No.",BudgetGL);
                               Budget.SETRANGE(Budget."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                               Budget.SETRANGE(Budget."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                               Budget.SETRANGE(Budget."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                               Budget.SETRANGE(Budget."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                                   Budget.CALCSUMS(Budget.Amount);
                                   BudgetAmount:= Budget.Amount;
        
                          //get the summation on the actuals
                            ActualsAmount:=0;
                            Actuals.RESET;
                            Actuals.SETCURRENTKEY(Actuals."Analysis View Code",Actuals."Dimension 1 Value Code",
                            Actuals."Dimension 2 Value Code",Actuals."Dimension 3 Value Code",Actuals."Dimension 4 Value Code",
                            Actuals."Posting Date",Actuals."G/L Account No.");
                            Actuals.SETRANGE(Actuals."Analysis View Code",BCSetup."Analysis View Code");
                            Actuals.SETRANGE(Actuals."Dimension 1 Value Code",PayLine."Global Dimension 1 Code");
                            Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PayLine."Shortcut Dimension 2 Code");
                            Actuals.SETRANGE(Actuals."Dimension 3 Value Code",PayLine."Shortcut Dimension 3 Code");
                            Actuals.SETRANGE(Actuals."Dimension 4 Value Code",PayLine."Shortcut Dimension 4 Code");
                            Actuals.SETRANGE(Actuals."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Actuals.SETRANGE(Actuals."G/L Account No.",BudgetGL);
                               Actuals.CALCSUMS(Actuals.Amount);
                               ActualsAmount:= Actuals.Amount;
        
                          //get the committments
                            CommitmentAmount:=0;
                            Commitments.RESET;
                            Commitments.SETCURRENTKEY(Commitments.Budget,Commitments."G/L Account No.",
                            Commitments."Posting Date",Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                            Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                            Commitments.SETRANGE(Commitments.Budget,BCSetup."Current Budget Code");
                            Commitments.SETRANGE(Commitments."G/L Account No.",BudgetGL);
                            Commitments.SETRANGE(Commitments."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code");
                            Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code");
                            Commitments.setrange(Commitments.Reverse,false);
                               Commitments.CALCSUMS(Commitments.Amount);
                               CommitmentAmount:= Commitments.Amount;
        
                           //check if there is any budget
                           IF (BudgetAmount<=0) AND NOT (BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('No Budget To Check Against');
                           END ELSE BEGIN
                            IF (BudgetAmount<=0) THEN BEGIN
                             IF NOT CONFIRM(Text0003,TRUE) THEN BEGIN
                                ERROR('Budgetary Checking Process Aborted');
                             END;
                            END;
                           END;
        
                           //check if the actuals plus the amount is greater then the budget amount
                           IF ((CommitmentAmount + PayLine."Amount LCY"+ActualsAmount)>BudgetAmount )
                           AND NOT ( BCSetup."Allow OverExpenditure") THEN  BEGIN
                              ERROR('The Amount Voucher No %1  %2 %3  Exceeds The Budget By %4',
                              PayLine.No,'Staff Imprest' ,PayLine.No,
                                FORMAT(ABS(BudgetAmount-(CommitmentAmount + PayLine."Amount LCY"))));
                            END ELSE BEGIN
                            //ADD A CONFIRMATION TO ALLOW USER TO DECIDE WHETHER TO CONTINUE
                                IF ((CommitmentAmount + PayLine."Amount LCY"+ ActualsAmount)>BudgetAmount) THEN BEGIN
                                    IF NOT CONFIRM(Text0001+
                                    FORMAT(ABS(BudgetAmount-(CommitmentAmount + ActualsAmount+PayLine."Amount LCY")))
                                    +Text0002,TRUE) THEN BEGIN
                                       ERROR('Budgetary Checking Process Aborted');
                                    END;
                                END;
        
                                Commitments.RESET;
                                Commitments.INIT;
                                EntryNo+=1;
                                Commitments."Line No.":=EntryNo;
                                Commitments.Date:=TODAY;
                                Commitments."Posting Date":=ImprestHeader.Date;
                                Commitments."Document Type":=Commitments."Document Type"::StaffAdvance;
                                Commitments."Document No.":=ImprestHeader."No.";
                                Commitments.Amount:=PayLine."Amount LCY";
                                commitments.description := payline.purpose;
                                Commitments."Month Budget":=BudgetAmount;
                                Commitments."Month Actual":=ActualsAmount;
                                Commitments.Committed:=TRUE;
                                Commitments."Committed By":=USERID;
                                Commitments."Committed Date":=ImprestHeader.Date;
                                Commitments."G/L Account No.":=BudgetGL;
                                Commitments."Committed Time":=TIME;
        //                       // Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                                Commitments.validate("Shortcut Dimension 1 Code",PayLine."Global Dimension 1 Code";
                                Commitments.validate("Shortcut Dimension 2 Code",PayLine."Shortcut Dimension 2 Code";
                                Commitments.validate("Shortcut Dimension 3 Code",PayLine."Shortcut Dimension 3 Code";
                                Commitments.validate("Shortcut Dimension 4 Code",PayLine."Shortcut Dimension 4 Code";
                                Commitments.Budget:=BCSetup."Current Budget Code";
                                Commitments.Type:=ImprestHeader."Account Type";
                                Commitments."Vendor/Cust No.":=ImprestHeader."Account No.";
                                Commitments."Document Line No." := PayLine."Line No.";
                                Commitments.INSERT;
                                //Tag the Imprest Line as Committed
                                  PayLine.Committed:=TRUE;
                                  PayLine.MODIFY;
                                //End Tagging Imprest Lines as Committed
                            END;
        
                  UNTIL PayLine.NEXT=0;
                END;
          END
        ELSE//budget control not mandatory
          BEGIN
        
          END;
        MESSAGE('Budgetary Checking Completed Successfully');
        ******************************}
        */

    end;

    procedure CheckPurchaseRequisition(var PurchaseReqHeader: Record 51523180)
    var
        PurchaseReqLine: Record "Purchase Req Line";
        Amount: Decimal;
        GLAcc: Record 15;
        Item: Record 27;
        FirstDay: Date;
        LastDay: Date;
        CurrMonth: Integer;
        Budget: Record 366;
        BudgetAmount: Decimal;
        Actuals: Record 365;
        ActualsAmount: Decimal;
        CommitmentAmount: Decimal;
        FixedAssetsDet: Record "Fixed Asset";
        FAPostingGRP: Record 5606;
        EntryNo: Integer;
        Commitments: Record 51523125;
        CommittedLines: Record 51523125;
        GLBudgetEntry: Record 96;
        GLAccount: Record 15;
    begin
        //First Update Analysis View
        PurchaseReqHeader.TESTFIELD(Department);
        UpdateAnalysisView();
        Commitments.RESET;
        IF Commitments.FIND('+') THEN
            EntryNo := Commitments."Entry No";

        Commitments.RESET;
        Commitments.SETRANGE("Commitment Type", Commitments."Commitment Type"::Committed);
        Commitments.SETRANGE(Reversed, FALSE);
        Commitments.SETRANGE("Commitment No", PurchaseReqHeader."No.");
        IF Commitments.FINDFIRST THEN
            ERROR('Ùommittment entries Already Exist for this Document');
        //get the budget control setup first to determine if it mandatory or not
        BCSetup.RESET;
        BCSetup.GET();
        IF BCSetup.Mandatory THEN//budgetary control is mandatory
          BEGIN
            //check if the dates are within the specified range in relation to the payment header table
            IF (PurchaseReqHeader."Document Date" < BCSetup."Current Budget Start Date") THEN BEGIN
                ERROR('The Current Date %1 In The Requisition Does Not Fall Within Budget Dates %2 - %3', PurchaseReqHeader."Document Date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");
            END
            ELSE IF (PurchaseReqHeader."Document Date" > BCSetup."Current Budget End Date") THEN BEGIN
                ERROR('The Current Date %1 In The Order Does Not Fall Within Budget Dates %2 - %3', PurchaseReqHeader."Document Date",
                BCSetup."Current Budget Start Date", BCSetup."Current Budget End Date");

            END;
            //Is budget Available
            CheckIfBlocked(BCSetup."Current Budget Code");
            //Get Commitment Lines

            //IF Commitments.FIND('+') THEN
            //EntryNo:=Commitments."Line No.";

            //get the lines related to the payment header
            PurchaseReqLine.RESET;
            PurchaseReqLine.SETRANGE(PurchaseReqLine."Document Type", PurchaseReqHeader."Document Type");
            PurchaseReqLine.SETRANGE(PurchaseReqLine."No.", PurchaseReqHeader."No.");
            IF PurchaseReqLine.FINDFIRST THEN BEGIN
                REPEAT
                    ShortcutDimCode[3] := PurchaseReqHeader.Department;
                    /* no longer there in new versions
                             //Get the Dimension Here
                               IF PurchLine."Line No." <> 0 THEN
                                    DimMgt.ShowDocDim(
                                      DATABASE::"Purchase Line",PurchLine."Document Type",PurchLine."Document No.",
                                      PurchLine."Line No.",ShortcutDimCode)
                                  ELSE
                                    DimMgt.ShowTempDim(ShortcutDimCode);
                             //Had to be put here for the sake of Calculating Individual Line Entries
                             */
                    //check the type of account in the payments line
                    //Item
                    /* IF PurchaseReqLine.Type = PurchaseReqLine.Type::Item THEN BEGIN
                        Item.RESET;
                        IF NOT Item.GET(PurchaseReqLine."Type No.") THEN
                            ERROR('Item Does not Exist');

                        Item.TESTFIELD("Item G/L Budget Account");
                        BudgetGL := Item."Item G/L Budget Account";
                    END; *///TODO
                    /*
                    IF PurchaseReqLine.Type=PurchaseReqLine.Type::"Fixed Asset" THEN BEGIN
                            FixedAssetsDet.RESET;
                            FixedAssetsDet.SETRANGE(FixedAssetsDet."No.",PurchaseReqLine."No.");
                              IF FixedAssetsDet.FIND('-') THEN BEGIN
                                  FAPostingGRP.RESET;
                                  FAPostingGRP.SETRANGE(FAPostingGRP.Code,FixedAssetsDet."FA Posting Group");
                                  IF FAPostingGRP.FIND('-') THEN
                                    IF PurchLine."FA Posting Type"=PurchaseReqLine."FA Posting Type"::Maintenance THEN
                                     BEGIN
                                        BudgetGL:=FAPostingGRP."Maintenance Expense Account";
                                          IF BudgetGL ='' THEN
                                            ERROR('Ensure Fixed Asset No %1 has the Maintenance G/L Account',PurchLine."No.");
                                    END ELSE BEGIN
                                        BudgetGL:=FAPostingGRP."Acquisition Cost Account";
                                           IF BudgetGL ='' THEN
                                              ERROR('Ensure Fixed Asset No %1 has the Acquisition G/L Account',PurchLine."No.");
                                     END;
                              END;
                    END;
                   */
                    /* IF PurchaseReqLine.Type = PurchaseReqLine.Type::Service THEN BEGIN
                        BudgetGL := PurchaseReqLine."Type No.";
                        IF GLAcc.GET(PurchaseReqLine."Type No.") THEN
                            GLAcc.TESTFIELD("Vote Book Entry", TRUE);
                    END; *///TODO

                    //End Checking Account in Payment Line

                    //check the votebook now
                    FirstDay := DMY2DATE(1, DATE2DMY(PurchaseReqHeader."Document Date", 2), DATE2DMY(PurchaseReqHeader."Document Date", 3));
                    CurrMonth := DATE2DMY(PurchaseReqHeader."Document Date", 2);
                    IF CurrMonth = 12 THEN BEGIN
                        LastDay := DMY2DATE(1, 1, DATE2DMY(PurchaseReqHeader."Document Date", 3) + 1);
                        LastDay := CALCDATE('-1D', LastDay);
                    END
                    ELSE BEGIN
                        CurrMonth := CurrMonth + 1;
                        LastDay := DMY2DATE(1, CurrMonth, DATE2DMY(PurchaseReqHeader."Document Date", 3));
                        LastDay := CALCDATE('-1D', LastDay);
                    END;
                    //check the summation of the budget in the database
                    IF BCSetup."Allow OverExpenditure" THEN
                        BudgetAmount := BCSetup."Over Expenditure Limit";
                    GLBudgetEntry.RESET;
                    GLBudgetEntry.SETCURRENTKEY(GLBudgetEntry."Budget Name", GLBudgetEntry.Date, GLBudgetEntry."G/L Account No.",
                    GLBudgetEntry."Global Dimension 1 Code", GLBudgetEntry."Global Dimension 2 Code");
                    GLBudgetEntry.SETRANGE(GLBudgetEntry."Budget Name", BCSetup."Current Budget Code");
                    GLBudgetEntry.SETRANGE(GLBudgetEntry.Date, BCSetup."Current Budget Start Date", LastDay);
                    GLBudgetEntry.SETRANGE(GLBudgetEntry."G/L Account No.", BudgetGL);
                    //  Budget.SETRANGE(Budget."Dimension 1 Value Code",PurchLine."Shortcut Dimension 1 Code");
                    // Budget.SETRANGE(Budget."Dimension 2 Value Code",PurchLine."Shortcut Dimension 2 Code");
                    GLBudgetEntry.SETRANGE(GLBudgetEntry."Budget Dimension 3 Code", PurchaseReqHeader.Department);
                    // Budget.SETRANGE(Budget."Dimension 4 Value Code",ShortcutDimCode[4]);
                    GLBudgetEntry.CALCSUMS(GLBudgetEntry.Amount);
                    BudgetAmount := GLBudgetEntry.Amount;

                    //get the summation on the actuals
                    ActualsAmount := 0;
                    /*
                    Actuals.RESET;
                    Actuals.SETCURRENTKEY(Actuals."Analysis View Code",Actuals."Dimension 1 Value Code",
                    Actuals."Dimension 2 Value Code",Actuals."Dimension 3 Value Code",Actuals."Dimension 4 Value Code",
                    Actuals."Posting Date",Actuals."Account No.");
                    Actuals.SETRANGE(Actuals."Analysis View Code",BCSetup."Analysis View Code");
                    //Actuals.SETRANGE(Actuals."Dimension 1 Value Code",PurchLine."Shortcut Dimension 1 Code");
                    //Actuals.SETRANGE(Actuals."Dimension 2 Value Code",PurchLine."Shortcut Dimension 2 Code");
                    Actuals.SETRANGE(Actuals."Dimension 3 Value Code",ShortcutDimCode[3]);
                    //Actuals.SETRANGE(Actuals."Dimension 4 Value Code",ShortcutDimCode[4]);
                    Actuals.SETRANGE(Actuals."Posting Date",BCSetup."Current Budget Start Date",LastDay);
                    Actuals.SETRANGE(Actuals."Account No.",BudgetGL);
                    */
                    //Base actuals on g/l entry net change

                    GLAccount.RESET;
                    GLAccount.SETRANGE("No.", BudgetGL);
                    GLAccount.SETRANGE("Date Filter", BCSetup."Current Budget Start Date", LastDay);
                    //GLAccount.SETRANGE("Department Filter", PurchaseReqHeader.Department);//TODO
                    IF GLAccount.FINDLAST THEN BEGIN

                        GLAccount.CALCFIELDS(GLAccount."Net Change");
                        ActualsAmount := GLAccount."Net Change";
                    END;
                    //get the committments
                    CommitmentAmount := 0;
                    Commitments.RESET;
                    Commitments.SETCURRENTKEY(Budget, Commitments.Account, Commitments."Commitment Date");
                    //,Commitments."Shortcut Dimension 1 Code",Commitments."Shortcut Dimension 2 Code",
                    // Commitments."Shortcut Dimension 3 Code",Commitments."Shortcut Dimension 4 Code");
                    Commitments.SETRANGE(Commitments.Budget, BCSetup."Current Budget Code");
                    Commitments.SETRANGE(Commitments.Account, BudgetGL);
                    Commitments.SETRANGE(Commitments."Commitment Date", BCSetup."Current Budget Start Date", LastDay);
                    //Commitments.SETRANGE(Commitments."Shortcut Dimension 1 Code",PurchLine."Shortcut Dimension 1 Code");
                    // Commitments.SETRANGE(Commitments."Shortcut Dimension 2 Code",PurchLine."Shortcut Dimension 2 Code");
                    Commitments.SETRANGE(Commitments."Dimension 3 Value Code", PurchaseReqHeader.Department);
                    //Commitments.SETRANGE(Commitments."Shortcut Dimension 4 Code",ShortcutDimCode[4]);
                    Commitments.CALCSUMS(Commitments."Committed Amount");
                    CommitmentAmount := Commitments."Committed Amount";

                    //check if there is any budget
                    IF (BudgetAmount = 0) THEN //-ABS(ActualsAmount)-CommitmentAmount)<=0) THEN
                     BEGIN
                        ERROR('No Budget To Check Against');
                    END;

                    //check if the actuals plus the amount is greater then the budget amount
                    IF (PurchaseReqLine."Estimated Cost" > (BudgetAmount - ABS(ActualsAmount) - CommitmentAmount)) THEN BEGIN
                        ERROR('The Amount On the requisition No %1  %2 %3  Exceeds The Budget By %4',
                        PurchaseReqLine."No.", PurchaseReqLine.Type, PurchaseReqLine."Type No.",
                          FORMAT(ABS(PurchaseReqLine."Estimated Cost") - (BudgetAmount - ABS(ActualsAmount) - CommitmentAmount)));
                    END
                    ELSE BEGIN
                        MESSAGE('Budget check succeeded');
                        Commitments.RESET;
                        Commitments.INIT;
                        EntryNo += 1;
                        Commitments."Entry No" := EntryNo;
                        Commitments."Commitment Date" := PurchaseReqHeader."Document Date";
                        //Commitments."Posting Date":=PurchHeader."Document Date";
                        /*
                        IF PurchHeader.DocApprovalType=PurchHeader.DocApprovalType::Purchase THEN
                            Commitments."Document Type":=Commitments."Document Type"::"0"
                        ELSE
                            Commitments."Document Type":=Commitments."Document Type"::"1";

                        IF PurchHeader."Document Type"=PurchHeader."Document Type"::Invoice THEN
                            Commitments."Document Type":=Commitments."Document Type"::"5";
                            */
                        Commitments."Commitment No" := PurchaseReqHeader."No.";

                        //Commitments."Month Budget":=BudgetAmount;
                        //Commitments."Month Actual":=ActualsAmount;
                        Commitments.User := USERID;
                        Commitments."Committed Amount" := PurchaseReqLine."Estimated Cost";
                        Commitments."Commitment Date" := PurchaseReqHeader."Document Date";
                        Commitments.Account := BudgetGL;
                        Commitments."Dimension 3 Value Code" := PurchaseReqHeader.Department;
                        /* Commitments."Committed Time":=TIME;
                         Commitments."Committed Machine":=ENVIRON('COMPUTERNAME');
                         Commitments."Shortcut Dimension 1 Code":=PurchLine."Shortcut Dimension 1 Code";
                         Commitments."Shortcut Dimension 2 Code":=PurchLine."Shortcut Dimension 2 Code";
                         Commitments."Shortcut Dimension 3 Code":=ShortcutDimCode[3];
                         Commitments."Shortcut Dimension 4 Code":=ShortcutDimCode[4];*/
                        Commitments.Budget := BCSetup."Current Budget Code";
                        Commitments."Commitment Type" := Commitments."Commitment Type"::Committed;
                        //Commitments."Vendor/Cust No.":=PurchHeader."Buy-from Vendor No.";
                        Commitments."Commitment Line No" := PurchaseReqLine."Line No.";
                        Commitments.INSERT;
                        //Tag the Purchase Line as Committed
                        PurchaseReqLine.Committed := TRUE;
                        PurchaseReqLine.MODIFY;
                        //End Tagging PurchLines as Committed
                    END;

                UNTIL PurchaseReqLine.NEXT = 0;
            END;
            MESSAGE('Commitment entries Successfully created');
        END
        ELSE//budget control not mandatory
          BEGIN

        END;

    end;

    procedure ReversePRLinesEntries(DocumentType: Option LPO,Requisition,Imprest,"Payment Voucher",PettyCash; DocNo: Code[20])
    var
        PurchaseLine: Record 39;
        Commitments: Record 51523125;
        CommittedLines: Record 51523125;
    begin
        //Get Commitment Lines


        PurchaseLine.RESET;
        PurchaseLine.SETRANGE("Document No.", DocNo);
        IF PurchaseLine.FINDFIRST THEN BEGIN
            REPEAT
                /*Commitments.RESET;
                 IF Commitments.FIND('+') THEN
                    EntryNo:=Commitments."Entry No";
                    */
                CommittedLines.RESET;
                //CommittedLines.SETRANGE(CommittedLines."Commitment No", PurchaseLine."PR NO");
                //CommittedLines.SETRANGE(CommittedLines."Commitment Line No", PurchaseLine."PR NO Line");//TODO
                CommittedLines.SETRANGE("Commitment Type", CommittedLines."Commitment Type"::Committed);
                CommittedLines.SETRANGE(CommittedLines.Reversed, FALSE);
                IF CommittedLines.FINDFIRST THEN BEGIN
                    REPEAT
                        Commitments.RESET;
                        Commitments.INIT;
                        EntryNo += 1;
                        Commitments := CommittedLines;
                        Commitments."Entry No" := EntryNo;
                        Commitments."Commitment Date" := TODAY;
                        Commitments."Committed Amount" := -Commitments."Committed Amount";
                        Commitments."Commitment Type" := Commitments."Commitment Type"::Reversal;

                        Commitments.INSERT;
                        CommittedLines.Reversed := TRUE;
                        CommittedLines.MODIFY;
                    UNTIL CommittedLines.NEXT = 0;
                END;
            UNTIL PurchaseLine.NEXT = 0;
        END;

    end;
}

