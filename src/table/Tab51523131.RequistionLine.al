
table 51523131 "Requistion Line"
{

    fields
    {
        field(1; "Requistion No"; Code[20])
        {

            trigger OnValidate()
            begin
                /*
                 IF ReqHeader.GET("Requistion No") THEN BEGIN
                   IF ReqHeader."Global Dimension 1 Code"='' THEN
                      ERROR('Please Select the Department Requisitioning')
                 END;
                 */

            end;
        }
        field(3; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,G/L Account,Item';
            OptionMembers = " ","G/L Account",Item;
        }
        field(5; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = IF (Type = CONST("G/L Account")) "G/L Account"
            ELSE IF (Type = CONST(Item)) Item;
            //todo ELSE IF (Type = CONST(3)) Resource;

            trigger OnValidate()
            begin
                IF Type = Type::Item THEN BEGIN
                    IF QtyStore.GET("No.") THEN
                        //todoQtyStore.CALCFIELDS(QtyStore.Inventory, QtyStore."Qty on Request");
                        //todo"Qty in store" := QtyStore.Inventory - QtyStore."Qty on Request";
                        Description := QtyStore.Description;
                    "Unit Price" := QtyStore."Unit Cost";
                    "Line Amount" := "Unit Price" * Quantity;

                    /*Modified*/

                    //Validate Item
                    //todo  GLAccount.GET(QtyStore."Item G/L Budget Account");
                    GLAccount.CheckGLAcc;
                    GLAccount.TESTFIELD("Direct Posting", TRUE);

                    IF ReqHeader.GET("Requistion No") THEN BEGIN
                        EVALUATE(CurrMonth, FORMAT(DATE2DMY(ReqHeader."Request date", 2)));
                        EVALUATE(CurrYR, FORMAT(DATE2DMY(ReqHeader."Request date", 3)));
                        EVALUATE(BudgetDate, FORMAT('01' + '/' + CurrMonth + '/' + CurrYR));
                    END;


                    //Get Budget for the G/L
                    IF GenLedSetup.GET THEN BEGIN
                        //todo GLAccount.SETFILTER(GLAccount."Budget Filter", GenLedSetup."Current Budget");
                        //todo  GLAccount.SETRANGE(GLAccount."No.", QtyStore."Item G/L Budget Account");
                        //GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",GenLedSetup."Current Budget End Date");
                        GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                        /*Get the exact Monthly Budget*/
                        GLAccount.SETRANGE(GLAccount."Date Filter", BudgetDate);
                        IF GLAccount.FIND('-') THEN BEGIN
                            GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                            Budget := GLAccount."Budgeted Amount" - GLAccount."Net Change";
                            "Current Month Budget" := Budget;
                        END;
                        GLAccount.RESET;
                        //todo GLAccount.SETFILTER(GLAccount."Budget Filter", GenLedSetup."Current Budget");
                        //todo  GLAccount.SETRANGE(GLAccount."No.", QtyStore."Item G/L Budget Account");
                        //todo GLAccount.SETRANGE(GLAccount."Date Filter", GenLedSetup."Current Budget Start Date", GenLedSetup."Current Budget End Date");
                        GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                        IF GLAccount.FIND('-') THEN BEGIN
                            GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                            "Total Budget" := GLAccount."Budgeted Amount";
                        END;

                    END;


                END;

                IF Type = Type::"G/L Account" THEN BEGIN
                    GLAccount.GET("No.");
                    GLAccount.CheckGLAcc;
                    GLAccount.TESTFIELD("Direct Posting", TRUE);
                    Description := GLAccount.Name;

                    IF ReqHeader.GET("Requistion No") THEN BEGIN
                        EVALUATE(CurrMonth, FORMAT(DATE2DMY(ReqHeader."Request date", 2)));
                        EVALUATE(CurrYR, FORMAT(DATE2DMY(ReqHeader."Request date", 3)));
                        EVALUATE(BudgetDate, FORMAT('01' + '/' + CurrMonth + '/' + CurrYR));
                    END;

                    //Get Budget for the G/L
                    IF GenLedSetup.GET THEN BEGIN
                        //todo GLAccount.SETFILTER(GLAccount."Budget Filter", GenLedSetup."Current Budget");
                        GLAccount.SETRANGE(GLAccount."No.", "No.");
                        //GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",GenLedSetup."Current Budget End Date");
                        GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                        /*Get the exact Monthly Budget*/
                        GLAccount.SETRANGE(GLAccount."Date Filter", BudgetDate);
                        IF GLAccount.FIND('-') THEN BEGIN
                            GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                            Budget := GLAccount."Budgeted Amount" - GLAccount."Net Change";
                            "Current Month Budget" := Budget;
                        END;
                        GLAccount.RESET;
                        //todo GLAccount.SETFILTER(GLAccount."Budget Filter", GenLedSetup."Current Budget");
                        GLAccount.SETRANGE(GLAccount."No.", "No.");
                        //todo GLAccount.SETRANGE(GLAccount."Date Filter", GenLedSetup."Current Budget Start Date", GenLedSetup."Current Budget End Date");
                        GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                        IF GLAccount.FIND('-') THEN BEGIN
                            GLAccount.CALCFIELDS(GLAccount."Budgeted Amount", GLAccount."Net Change");
                            "Total Budget" := GLAccount."Budgeted Amount";
                        END;

                    END;
                END;

            end;
        }
        field(6; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(7; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                IF Type = Type::Item THEN BEGIN
                    IF QtyStore.GET("No.") THEN
                        //todo QtyStore.CALCFIELDS(QtyStore.Inventory, QtyStore."Qty on Request");
                        //todo "Qty in store" := QtyStore.Inventory - QtyStore."Qty on Request";
                        Description := QtyStore.Description;
                    "Line Amount" := "Unit Price" * Quantity;
                END;
            end;
        }
        field(9; "Qty in store"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Type = Type::Item THEN
                    "Line Amount" := "Unit Price" * Quantity;
            end;
        }
        field(10; "Request Status"; Option)
        {
            Editable = true;
            OptionMembers = Open,Released,Approved,Closed,Rejected;
        }
        field(11; "Action Type"; Option)
        {
            OptionMembers = " ",Issue,"Ask for Quote";

            trigger OnValidate()
            begin
                IF Type = Type::"G/L Account" THEN BEGIN
                    IF "Action Type" = "Action Type"::Issue THEN
                        ERROR('You cannot Issue a G/L Account please order for it')
                END;


                //Compare Quantity in Store and Qty to Issue
                IF Type = Type::Item THEN BEGIN
                    IF "Action Type" = "Action Type"::Issue THEN BEGIN
                        IF Quantity > "Qty in store" THEN
                            ERROR('You cannot Issue More than what is available in store')
                    END;
                END;
            end;
        }
        field(12; "Unit of Measure"; Code[20])
        {
            TableRelation = "Unit of Measure";
        }
        field(13; "Total Budget"; Decimal)
        {
        }
        field(14; "Current Month Budget"; Decimal)
        {
        }
        field(15; "Unit Price"; Decimal)
        {

            trigger OnValidate()
            begin
                IF Type = Type::Item THEN
                    "Line Amount" := "Unit Price" * Quantity;
            end;
        }
        field(16; "Line Amount"; Decimal)
        {
        }
    }

    keys
    {
        key(Key1; "Requistion No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        GLAccount: Record 15;
        GenLedSetup: Record 98;
        QtyStore: Record 27;
        GenPostGroup: Record 252;
        Budget: Decimal;
        CurrMonth: Code[10];
        CurrYR: Code[10];
        BudgDate: Text[30];
        ReqHeader: Record 51523130;
        BudgetDate: Date;
        YrBudget: Decimal;
}

