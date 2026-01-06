table 51523181 "Purchase Req Line"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            Description = 'Stores the reference to the requisition header in the database';
        }
        field(2;Type;Option)
        {
            Description = 'Stores the type of item being requisitioned can be Item, GL Account or Fixed Asset';
            OptionCaption = 'Item,Non-Stock Item,Service,Fixed Asset';
            OptionMembers = Item,"Non-Stock Item",Service,"Fixed Asset";

            trigger OnValidate()
            begin
                IF PurchaseReqHeader.GET("No.") THEN BEGIN
                  PurchaseReqHeader.TESTFIELD("Requisitioned By");
                  IF UserSetupRec.GET(PurchaseReqHeader."Requisitioned By") THEN BEGIN
                    "Employee No.":=UserSetupRec."Employee ID";
                    END;
                  END;
            end;
        }
        field(3;"Type No.";Code[50])
        {
            Description = 'Stores the reference code the item being requisitioned for.';
            //todo TableRelation = IF (Type=CONST(Item)) Item."No."
            //                 ELSE IF (Type=CONST("Non-Stock Item")) "Nonstock Item"
            //                 ELSE IF (Type=CONST(Service)) "G/L Account"
            //                 ELSE IF (Type=CONST("Fixed Asset")) "Fixed Asset"."No." WHERE ("Responsible Employee"=FIELD("Employee No."),
            //                 "Acquisition Cost"=FILTER(0));

            trigger OnValidate()
            var
                ItemTab: Record "27";
                Nonstock: Record "5718";
                Service: Record "G/L Account";
            begin
                IF Type=Type::Item THEN BEGIN
                  ItemTab.GET("Type No.");
                 //todo "Budget GL Account":=ItemTab."Item G/L Budget Account";
                  VALIDATE("Budget GL Account");
                  ItemTab.CALCFIELDS(Inventory);
                  "Total Items in Stock":=ItemTab.Inventory;
                  VALIDATE("Unit of Measure",ItemTab."Base Unit of Measure");
                  END
                ELSE IF Type=Type::"Non-Stock Item" THEN BEGIN
                   Nonstock.GET("Type No.");
                //todo  "Budget GL Account":=Nonstock."Budget G/L Account";
                  VALIDATE("Budget GL Account");
                  END
                ELSE IF Type=Type::"Fixed Asset" THEN BEGIN
                  FixedAsset.GET("Type No.");
                  Description:=FixedAsset.Description;
                  IF FAPostingGroupRec.GET(FixedAsset."FA Posting Group") THEN
                    BEGIN
                      "Budget GL Account":=FAPostingGroupRec."Acquisition Cost Account";
                      VALIDATE("Budget GL Account");
                  END;
                END ELSE IF Type=Type::Service THEN BEGIN
                  "Budget GL Account":="Type No.";
                  VALIDATE("Budget GL Account");
                  END;
            end;
        }
        field(4;Description;Text[100])
        {
            Description = 'Stores the description of the item being requisitioned for';
            Editable = false;
        }
        field(5;Purpose;Text[100])
        {
            Description = 'Stores the purpose of the requisition for the item in the database';
        }
        field(6;Qty;Decimal)
        {
            Description = 'Stores the quantity being requisitioned for in the database';

            trigger OnValidate()
            begin
                PurchasesPayablesSetup.GET;
              //todo  IF PurchasesPayablesSetup."Use Procurement Plan" THEN
                  ValidatePPlanQuantity;
            end;
        }
        field(7;"Unit of Measure";Code[10])
        {
            Description = 'Stores the reference code of the unit of measure in the database';
            TableRelation = IF (Type=CONST(Item)) "Item Unit of Measure".Code WHERE ("Item No."=FIELD("Type No."))
                            ELSE IF (Type=CONST("Non-Stock Item")) "Unit of Measure".Code;
        }
        field(8;"Units per Unit of Measure";Decimal)
        {
            Description = 'Stores the number of units in the unit of measure for the item in the database';
        }
        field(9;"Unit Direct Cost";Decimal)
        {
            Description = 'Stores the unit direct cost of the item in the database';
        }
        field(10;"Total Units Due";Decimal)
        {
            Description = 'Stores the total units due in the requisition';
        }
        field(11;"Total Cost";Decimal)
        {
            Description = 'Stores the total cost expected in the database i.e. Unit Direct Cost * Total Units Due';

            trigger OnValidate()
            begin
                      //Amount:=("Daily Rate"*"No of Days Traveled");
                
                    "Total Allocation":=0;
                    "Total Expenditure":=0;
                    "Total Commitments":=0;
                     Balance:=0;
                    "Balance Less this Entry":=0;
                
                     IF "Budget GL Account"<>'' THEN BEGIN
                        IF "Total Cost"<=0 THEN
                        ERROR('Please enter the Total Cost');
                
                       //Confirm the Amount to be issued doesnot exceed the budget and amount Committed
                      /*  EVALUATE(CurrMonth,FORMAT(DATE2DMY(Date,2)));
                        EVALUATE(CurrYR,FORMAT(DATE2DMY(Date,3)));
                        EVALUATE(BudgetDate,FORMAT('01'+'/'+CurrMonth+'/'+CurrYR));
                
                          //Get the last day of the month
                
                          LastDay:=CALCDATE('1M', BudgetDate);
                          LastDay:=CALCDATE('-1D',LastDay);
                       */
                
                
                        //Get Budget for the G/L
                      IF GenLedSetup.GET THEN BEGIN
                       //todo GLAccount.SETFILTER(GLAccount."Budget Filter",GenLedSetup."Current Budget");
                        GLAccount.SETRANGE(GLAccount."No.","Budget GL Account");
                        GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                        /*Get the exact Monthly Budget*/
                        //Start from first date of the budget.//BudgetDate
                        //GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",LastDay);
                
                   //*****///EWN ADJUSTMENT FOR YEARLY BUDGET
                      //tood  GLAccount.SETRANGE(GLAccount."Date Filter",GenLedSetup."Current Budget Start Date",GenLedSetup."Current Budget End Date");
                
                      //Cater for Branch
                       IF "Global Dimension 1 Code" <> '' THEN
                          GLAccount.SETRANGE(GLAccount."Global Dimension 1 Filter","Global Dimension 1 Code");
                
                        IF GLAccount.FIND('-') THEN BEGIN
                         GLAccount.CALCFIELDS(GLAccount."Budgeted Amount",GLAccount."Net Change");
                         MonthBudget:=GLAccount."Budgeted Amount";
                         Expenses:=GLAccount."Net Change";
                         BudgetAvailable:=GLAccount."Budgeted Amount"-GLAccount."Net Change";
                         "Total Allocation":=MonthBudget;
                         "Total Expenditure":=Expenses;
                         END;
                
                
                     END;
                
                     CommitmentEntries.RESET;
                     CommitmentEntries.SETCURRENTKEY(CommitmentEntries.Account);
                     CommitmentEntries.SETRANGE(CommitmentEntries.Account,"Budget GL Account");
                 ////CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",LastDay);
                
                   //*****///EWN ADJUSTMENT FOR YEARLY BUDGET
                    //todo CommitmentEntries.SETRANGE(CommitmentEntries."Commitment Date",GenLedSetup."Current Budget Start Date",GenLedSetup."Current Budget End Date");
                
                     /*Filter with Dimensions Here*/
                     IF "Global Dimension 1 Code" <> '' THEN
                         CommitmentEntries.SETRANGE(CommitmentEntries."Global Dimension 1","Global Dimension 1 Code");
                     CommitmentEntries.CALCSUMS(CommitmentEntries."Committed Amount");
                     CommittedAmount:=CommitmentEntries."Committed Amount";
                
                     //End of Confirming whether Budget Allows Posting
                
                
                     //Get Total in Other Unposted PV's
                     UnPostedReqAmt:=0;
                     UnPostedReqs.RESET;
                     //UnPostedReqs.SETRANGE("Journal Created",FALSE);
                     UnPostedReqs.SETRANGE(UnPostedReqs."Budget GL Account","Budget GL Account");
                     UnPostedReqs.SETRANGE(UnPostedReqs."Global Dimension 1 Code","Global Dimension 1 Code");
                
                
                     IF UnPostedReqs.FIND('-') THEN BEGIN
                     REPEAT
                      IF UnPostedReqs."No."<>"No." THEN
                       UnPostedReqAmt:=UnPostedReqAmt+UnPostedReqs."Total Cost";
                
                     UNTIL UnPostedReqs.NEXT=0;
                     END;
                
                
                
                     "Total Commitments":=CommittedAmount+UnPostedReqAmt;
                     Balance:=BudgetAvailable-CommittedAmount-UnPostedReqAmt;
                     "Balance Less this Entry":=BudgetAvailable-CommittedAmount-"Total Cost"-UnPostedReqAmt;
                     MODIFY;
                    END;
                
                    IF ("Total Allocation"=0) OR ("Balance Less this Entry"<=0) THEN BEGIN
                       "UnBudgeted?":=TRUE;
                       MESSAGE('There are insufficient budget funds. Try reducing the amount or Allocating more');
                      END
                    ELSE IF "Balance Less this Entry">0 THEN "UnBudgeted?":=FALSE;

            end;
        }
        field(12;"Total Units Issued";Decimal)
        {
            Description = 'Stores the total units issued to date for the item in the database';
        }
        field(13;Action2;Option)
        {
            Description = 'Stores the action tied to the item in the database';
            OptionMembers = Issue,"Ask for Quote";
        }
        field(14;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(15;"Budgeted ?";Boolean)
        {
            Description = 'Stores the state of the item in the database in relation to whether the item was budgetted for or not';
        }
        field(16;"Budgeted Amount";Decimal)
        {
            Description = 'Stores the budgeted amount for the item in the database';
        }
        field(17;Justification;Text[100])
        {
            Description = 'Stores the justification of the item if it was not budgeted for';
        }
        field(18;"Direct Quote";Boolean)
        {
        }
        field(19;Quotation;Boolean)
        {
        }
        field(20;"Ristricted Tender";Boolean)
        {
        }
        field(21;"National Open Tender";Boolean)
        {
        }
        field(22;"International Tender";Boolean)
        {
        }
        field(23;"Direct Tender";Boolean)
        {
        }
        field(24;"Request Proposal";Boolean)
        {
        }
        field(25;"National  Tender";Boolean)
        {
        }
        field(26;"Budget GL Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(27;"Budget GL Amount";Decimal)
        {
        }
        field(28;"Budget Remaining Amount";Decimal)
        {
        }
        field(29;"Item dimension";Code[50])
        {
            Description = 'Stores the dimension for the item to be used in determining the Approving  Departments';
         //todo   TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DIRECTORATE));
        }
        field(30;Status;Code[10])
        {
            InitValue = 'PENDING';
        }
        field(31;"Budget Status";Code[20])
        {
            InitValue = 'PENDING';
        }
        field(32;"Procurement Status";Code[20])
        {
        }
        field(33;"Non-Stock/Service No.";Integer)
        {
        }
        field(34;"Budget Holder Approval";Boolean)
        {
        }
        field(35;"Item HOD select";Boolean)
        {
        }
        field(36;"Budget Select";Boolean)
        {
        }
        field(37;"Procurement Select";Boolean)
        {
        }
        field(38;"Internal HOD Approved";Option)
        {
            OptionMembers = ready,neut,approve,reject;
        }
        field(39;"Budget Approved";Option)
        {
            OptionMembers = neut,approve,reject;
        }
        field(40;"Procurement Approved";Option)
        {
            OptionMembers = neut,approve,reject;
        }
        field(41;"Total Allocation";Decimal)
        {
        }
        field(42;"Total Expenditure";Decimal)
        {
        }
        field(43;"Total Commitments";Decimal)
        {
        }
        field(44;Balance;Decimal)
        {
        }
        field(45;"Balance Less this Entry";Decimal)
        {
        }
        field(46;"Global Dimension 1 Code";Code[10])
        {
        }
        field(47;"UnBudgeted?";Boolean)
        {
        }
        field(48;"Total Items in Stock";Decimal)
        {
            Editable = false;
        }
        field(49;"Item Balance less this";Decimal)
        {
        }
        field(50;"Lowest Quote Price";Decimal)
        {
            CalcFormula = Min("Purchase Line"."Direct Unit Cost");
            FieldClass = FlowField;
        }
        field(51;"Vendor Selected";Code[30])
        {
            TableRelation = "Vendor Selection"."Vendor No" WHERE (RFQ=FIELD("No."));
        }
        field(52;Specification;Text[250])
        {
        }
        field(68;"Document Type";Option)
        {
            OptionCaption = 'Purchase Requisition,RFQ';
            OptionMembers = "Purchase Requisition",RFQ;
        }
        field(69;"Requisition No";Code[30])
        {
        }
        field(70;Selected;Boolean)
        {
        }
        field(71;RFQcreated;Boolean)
        {
        }
        field(72;Committed;Boolean)
        {
        }
        field(73;"Estimated Cost";Decimal)
        {
        }
        field(74;"Proc Reason";Text[200])
        {
        }
        field(75;"Requisition Code";Code[20])
        {
            TableRelation = IF (Type=CONST(Service)) "Purchase Requisition Code"."Requisition Code" WHERE (Type=CONST(Service))
                            ELSE IF (Type=CONST("Fixed Asset")) "Fixed Asset"."No."
                            ELSE IF (Type=CONST(Item)) Item."No.";

            trigger OnValidate()
            begin
                // PurchaseRequisitionLine.RESET;
                // PurchaseRequisitionLine.SETRANGE(PurchaseRequisitionLine."Requisition Code","Requisition Code");
                // PurchaseRequisitionLine.SETRANGE(PurchaseRequisitionLine."No.","No.");
                // IF PurchaseRequisitionLine.FINDFIRST THEN BEGIN
                //  ERROR(Text00012);
                // END;

                // PurchaseSetup.GET;
                // IF PurchaseSetup."Use Procurement Plan"=TRUE THEN BEGIN
                //  ProcPlan.RESET;
                //  ProcPlan.SETRANGE(ProcPlan.Budget,Budget);
                //  IF ProcPlan.FINDFIRST THEN BEGIN
                //    ProcPlanLines.RESET;
                //    ProcPlanLines.SETRANGE(ProcPlanLines."Document No.",ProcPlan."No.");
                //    ProcPlanLines.SETRANGE(ProcPlanLines."No.","Requisition Code");
                //    IF NOT ProcPlanLines.FINDFIRST THEN BEGIN
                //      ERROR(Text00011,Budget);
                //    END;
                //  END;
                // END;

                IF (Type=Type::Service) THEN BEGIN
                  IF RequisitionCodes.GET(Type,"Requisition Code") THEN BEGIN
                     Type:=RequisitionCodes.Type;
                     "Type No.":=RequisitionCodes."No.";
                     Description:=RequisitionCodes.Description;
                    VALIDATE("Type No.");
                  END;
                END;

                IF (Type=Type::Item) THEN BEGIN
                  Item.RESET;
                  Item.SETRANGE(Item."No.","Requisition Code");
                  IF Item.FINDFIRST THEN BEGIN
                    Type:=Type::Item;
                    "Type No.":="Requisition Code";
                    VALIDATE("Type No.");
                  END;
                END;

                IF (Type=Type::"Fixed Asset") THEN BEGIN
                  FixedAsset.RESET;
                  FixedAsset.SETRANGE(FixedAsset."No.","Requisition Code");
                  IF FixedAsset.FINDFIRST THEN BEGIN
                    Type:=Type::"Fixed Asset";
                    "Type No.":="Requisition Code";
                    VALIDATE("Type No.");
                  END;
                END
            end;
        }
        field(76;"Employee No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee";
        }
        field(77;"Procurement Plan No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Procurement Plan Header" WHERE ("Document Type"=FILTER("Departmental Plan"));
        }
        field(78;"Procurement Plan Line No.";Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Line No.","No.")
        {
            SumIndexFields = "Total Cost";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        PurchasesPayablesSetup.GET;
       //todo IF PurchasesPayablesSetup."Use Procurement Plan" THEN
          ValidateProcurementPlan;
    end;

    var
        Item: Record "27";
        LineReq: Record "Purchase Req Line";
        GenLedSetup: Record "General Ledger Setup";
        GLAccount: Record "G/L Account";
        MonthBudget: Decimal;
        Expenses: Decimal;
        BudgetAvailable: Decimal;
        CommitmentEntries: Record "51523125";
        CommittedAmount: Decimal;
        UnPostedReqs: Record "Purchase Req Line";
        UnPostedReqAmt: Decimal;
        PurchaseRequisitionLine: Record "Purchase Req Line";
        Text00011: Label 'This Item/Service/FA is not within the budget plan %1';
        Text00012: Label 'The Item code exists in this requisition';
        Text00013: Label 'The cost of this item exceeds what was budgeted in the plan Budget: %1';
        RequisitionCodes: Record "51523305";
        FixedAsset: Record "5600";
        FAPostingGroupRec: Record "5606";
        UserSetupRec: Record "User Setup";
        PurchaseReqHeader: Record "Purchase Req Header";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";

    procedure LastNSno()
    begin
    end;

    local procedure ValidatePPlanQuantity()
    var
        ProcurementPlanHeader: Record "Procurement Plan Header";
        ProcurementPlanLine: Record "Procurement Plan Line";
        RemainingQuantity: Decimal;
        Error001: Label 'Quantity cannot be greater than %1';
        CurrentSemester: Integer;
      //todo  ProcurementManagement: Codeunit Semester;
    begin
        PurchaseReqHeader.GET("No.");
        ProcurementPlanHeader.GET("Procurement Plan No.");
     //todo   ProcurementManagement.GetActiveProcurementPlanPeriod(ProcurementPlanHeader."Plan Period",CurrentSemester);

        IF Qty>xRec.Qty THEN
          ERROR(STRSUBSTNO(Error001,xRec.Qty));
        RemainingQuantity:=xRec.Qty-Qty;

        ProcurementPlanLine.GET(ProcurementPlanLine."Document Type"::"Departmental Plan","Procurement Plan No.",PurchaseReqHeader.Department,"Procurement Plan Line No.");
        IF CurrentSemester=1 THEN
          ProcurementPlanLine.VALIDATE("Quantity Rem. (1st Sem)",(ProcurementPlanLine."Quantity Rem. (1st Sem)"+RemainingQuantity));
        IF CurrentSemester=2 THEN
          ProcurementPlanLine.VALIDATE("Quantity Rem. (2nd Sem)",(ProcurementPlanLine."Quantity Rem. (2nd Sem)"+RemainingQuantity));
        IF CurrentSemester=3 THEN
          ProcurementPlanLine.VALIDATE("Quantity Rem. (3rd Sem)",(ProcurementPlanLine."Quantity Rem. (3rd Sem)"+RemainingQuantity));
        ProcurementPlanLine.MODIFY;
    end;

    local procedure ValidateProcurementPlan()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        Error000: Label 'Manual Entry is not allowed. Select items from the Procurement Plan.';
    begin
        PurchasesPayablesSetup.GET;
       //todo IF PurchasesPayablesSetup."Use Procurement Plan" THEN
          ERROR(Error000);
    end;
}

