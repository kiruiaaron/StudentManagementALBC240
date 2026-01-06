page 51523166 "Purchase Requisition Lines"
{
    Caption = 'Purchase Req Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Purchase Req Line";

    layout
    {
        area(content)
        {
            repeater(" ")
            {
                field(Type;Rec.Type)
                {

                    trigger OnValidate()
                    begin
                        IF (Rec.Type=Rec.Type::Service) THEN BEGIN
                        IsRequisitionCodeEditable:=TRUE;
                        IsTypeNoEditable:=FALSE;
                        END
                        ELSE
                         BEGIN
                           IsTypeNoEditable:=TRUE;
                           IsRequisitionCodeEditable:=FALSE;
                           END;
                    end;
                }
                field("Requisition Code";Rec."Requisition Code")
                {
                    Enabled = IsRequisitionCodeEditable;
                }
                field("Type No.";Rec."Type No.")
                {
                    Enabled = IsTypeNoEditable;

                    trigger OnValidate()
                    begin
                        //retrieve the description
                            getDescription();
                        //retrieve the unit cost of the item from the database
                            getItemUnitDirectCost();
                    end;
                }
                field("Procurement Plan No.";Rec."Procurement Plan No.")
                {
                }
                field(Description;Rec.Description)
                {
                }
                field(Specification;Rec.Specification)
                {
                }
                field("UnBudgeted?";Rec."UnBudgeted?")
                {
                    Visible = false;
                }
                field(Purpose;Rec.Purpose)
                {
                }
                field(Qty;Rec.Qty)
                {

                    trigger OnValidate()
                    begin
                        Rec."Total Units Due":=Rec.Qty * Rec."Units per Unit of Measure";
                        Rec."Total Cost":=Rec."Total Units Due" * Rec."Unit Direct Cost";
                        IF Rec."Total Cost"<>0 THEN Rec.VALIDATE("Total Cost");
                        getBudgetDetails();
                    end;
                }
                field("Unit of Measure";Rec."Unit of Measure")
                {

                    trigger OnValidate()
                    begin
                        //check if the type is item
                        IF Rec.Type=Rec.Type::Item THEN
                            BEGIN
                                IF Rec."Units per Unit of Measure"=0 THEN
                                     BEGIN
                                         //CurrForm.SAVERECORD;
                                         getItemUnitsPerUnitOfMeasure;
                                         Rec."Total Units Due":=Rec.Qty * Rec."Units per Unit of Measure";
                                         Rec."Total Cost":=Rec."Total Units Due" * Rec."Unit Direct Cost";
                                         Rec.VALIDATE("Total Cost");
                                     END;
                                     getBudgetDetails();
                            END;
                    end;
                }
                field("Units per Unit of Measure";Rec."Units per Unit of Measure")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec."Total Units Due":=Rec.Qty * Rec."Units per Unit of Measure";
                        Rec."Total Cost":=Rec."Total Units Due" * Rec."Unit Direct Cost";
                        Rec.VALIDATE("Total Cost");
                        getBudgetDetails();
                    end;
                }
                field("Total Items in Stock";Rec."Total Items in Stock")
                {
                }
                field("Budget GL Account";Rec."Budget GL Account")
                {
                }
                field("Budget GL Amount";Rec."Budget GL Amount")
                {
                }
                field("Estimated Cost";Rec."Estimated Cost")
                {
                }
                field("Actual Cost";Rec."Total Allocation")
                {
                }
                field("Allocated Vendor";Rec.Justification)
                {
                    Caption = '<Vendor Allocated>';
                }
                field(Reason;Rec."Proc Reason")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Select Procurement Plan")
            {
                Image = SelectEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Visible = UseProcurementPlan;

                trigger OnAction()
                var
                    //todo ProcurementManagement: Codeunit Semester;
                begin
                   //todo ProcurementManagement.GetProcurementPlanLines(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF (Rec.Type=Rec.Type::Service) THEN BEGIN
        IsRequisitionCodeEditable:=TRUE;
        IsTypeNoEditable:=FALSE;
        END
        ELSE
         BEGIN
           IsTypeNoEditable:=TRUE;
           IsRequisitionCodeEditable:=FALSE;
           END;
    end;

    trigger OnOpenPage()
    begin
        PurchasesPayablesSetup.GET;
       //todo UseProcurementPlan:=PurchasesPayablesSetup."Use Procurement Plan";
    end;

    var
        "Item Unit of Measure": Record "5404";
        Item: Record "27";
        GLAccount: Record "G/L Account";
        "Fixed Asset": Record "5600";
        ProcTable: Record "Purchase Req Header";
        LineReq: Record "Purchase Req Line";
        NONSTOK: Record "5718";
        IsTypeNoEditable: Boolean;
        IsRequisitionCodeEditable: Boolean;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        UseProcurementPlan: Boolean;

    procedure getDescription()
    var
        NONST: Record "5718";
        "G/LACC": Record "G/L Account";
    begin
        //check the type of item being requisitioned for
        IF Rec.Type=Rec.Type::Item THEN
            BEGIN
                Item.RESET;
                IF Item.GET(Rec."Type No.") THEN
                    BEGIN
                        Rec.Description:=Item.Description;
                        Rec."Item dimension":=Item."Global Dimension 1 Code" ;

                    END;
            END
        ELSE IF Rec.Type=Rec.Type::Service THEN
            BEGIN
               "G/LACC".RESET;
               IF "G/LACC".GET(Rec."Type No.") THEN
                   BEGIN
                       Rec.Description:="G/LACC".Name;
                       Rec."Units per Unit of Measure":=1;
                   END;
            END
        ELSE IF Rec.Type=Rec.Type::"Non-Stock Item" THEN
            BEGIN
                NONST.RESET;
                IF NONST.GET(Rec."Type No.") THEN
                    BEGIN
                        Rec.Description:=NONST.Description;
                        Rec."Units per Unit of Measure":=1;
                    END;
            END;
    end;

    procedure getItemUnitsPerUnitOfMeasure()
    begin
        //reset the item unit of measure record
        "Item Unit of Measure".RESET;
        "Item Unit of Measure".SETRANGE("Item Unit of Measure"."Item No.",Rec."Type No.");
        "Item Unit of Measure".SETRANGE("Item Unit of Measure".Code,Rec."Unit of Measure");

        IF "Item Unit of Measure".FIND('-') THEN
            BEGIN
                Rec."Units per Unit of Measure":="Item Unit of Measure"."Qty. per Unit of Measure"
            END
        ELSE
            BEGIN
                Rec."Units per Unit of Measure":=0;
            END;
    end;

    procedure getItemUnitDirectCost()
    begin
        //get the item direct cost from the database
        Item.RESET;
        NONSTOK.RESET;
        IF Rec.Type=Rec.Type::Item THEN
            BEGIN
                IF Item.GET(Rec."Type No.") THEN Rec."Unit Direct Cost":=Item."Unit Cost" ELSE Rec."Unit Direct Cost":=0;
            END
        ELSE IF Rec.Type=Rec.Type::"Non-Stock Item" THEN BEGIN
                IF NONSTOK.GET(Rec."Type No.") THEN Rec."Unit Direct Cost":=NONSTOK."Unit Price" ELSE Rec."Unit Direct Cost":=0;
            END;
    end;

    procedure getBudgetDetails()
    var
        GLSetup: Record "General Ledger Setup";
        BudgetEntry: Record "96";
        ItemBudget: Record "27";
        ReqHeader: Record "Purchase Req Header";
    begin
        //get the details of the item from the database

        ItemBudget.RESET;

        IF NOT ItemBudget.GET(Rec."Type No.") THEN EXIT ;

        //get the details of the header so as to retrieve the department from the database
        ReqHeader.RESET;
        ReqHeader.SETRANGE(ReqHeader."No.",Rec."No.");
        IF NOT ReqHeader.FIND('-') THEN EXIT;

        //get the details of the default budget from the general ledger setup
        GLSetup.RESET;
        GLSetup.GET();



        BudgetEntry.RESET;
      //TODO  BudgetEntry.SETRANGE(BudgetEntry."Budget Name",GLSetup."Current Budget");
      //TODO  BudgetEntry.SETRANGE(BudgetEntry."G/L Account No.",ItemBudget."Item G/L Budget Account");
        BudgetEntry.SETRANGE(BudgetEntry."Budget Dimension 3 Code",ReqHeader.Department);
        //BudgetEntry.SETRANGE(BudgetEntry."Global Dimension 1 Code",ReqHeader.Campus);

        IF BudgetEntry.FIND('-') THEN
         BEGIN
        //TODO   Rec."Budget GL Account":=ItemBudget."Item G/L Budget Account";
        //   Rec."Budget GL Amount":=BudgetEntry.Amount-BudgetEntry."Committed Amount";
        //   Rec."Budget Remaining Amount":=(BudgetEntry.Amount-BudgetEntry."Committed Amount")-"Total Cost";
        //   BudgetEntry."Committed Amount":=BudgetEntry."Committed Amount" + "Total Cost";
          BudgetEntry.MODIFY;
         END;
    end;

    procedure LastNSno()
    begin
        /*
        //MESSAGE(FORMAT(LineReq."Type No."));
        IF "Type No."='' THEN
          BEGIN
           LineReq.ASCENDING;
           LineReq.FINDLAST;
           MESSAGE(FORMAT(LineReq."Non-Stock/Service No."));
           "Non-Stock/Service No.":=LineReq."Non-Stock/Service No." + 5;
           //"Type No.":=FORMAT("Non-Stock/Service No.");
           //MODIFY;
          END;
        
        */

    end;
}

