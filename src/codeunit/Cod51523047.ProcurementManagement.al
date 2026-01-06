codeunit 51523047 "Procurement Management"
{

    trigger OnRun()
    begin
    end;

    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        ProgressWindow: Dialog;
        LineNo: Integer;
        ProcessedRecords: Integer;
        TotalRecords: Integer;

    procedure CreateConsolidatedProcurementPlanHeader(PlanPeriod: Code[20];TotalBudgetedAmount: Decimal;var ProcurementPlanNo: Code[20]): Boolean
    var
        Text000: Label 'Annual Consolidated Procurement Plan for %1';
        ProcurementPlanHeader2: Record "Procurement Plan Header";
    begin
        PurchasesPayablesSetup.GET;
       //TODO ProcurementPlanNo:=NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Procurement Plan Nos.",TODAY,TRUE);

        ProcurementPlanHeader2.INIT;
        ProcurementPlanHeader2."Document Type":=ProcurementPlanHeader2."Document Type"::"Consolidated Plan";
        ProcurementPlanHeader2."No.":=ProcurementPlanNo;
        ProcurementPlanHeader2.Description:=STRSUBSTNO(Text000,PlanPeriod);
        ProcurementPlanHeader2."Created By":=USERID;
        ProcurementPlanHeader2."Created Date":=TODAY;
        ProcurementPlanHeader2."No. Series":='';
        ProcurementPlanHeader2."Plan Period":=PlanPeriod;
        ProcurementPlanHeader2."Total Budgeted Amount":=TotalBudgetedAmount;
        EXIT(ProcurementPlanHeader2.INSERT);
    end;

    procedure CreateConsolidatedProcurementPlanLine(ProcurementPlanLine: Record "Procurement Plan Line";ProcurementPlanNo: Code[20];LineNo: Integer)
    var
        ProcurementPlanLine2: Record "Procurement Plan Line";
    begin
        ProcurementPlanLine2.INIT;
        ProcurementPlanLine2."Document Type":=ProcurementPlanLine2."Document Type"::"Consolidated Plan";
        ProcurementPlanLine2."Document No.":=ProcurementPlanNo;
        ProcurementPlanLine2."Line No.":=LineNo;
        ProcurementPlanLine2."Department Code":=ProcurementPlanLine."Department Code";
        ProcurementPlanLine2.Description:=ProcurementPlanLine.Description;
        ProcurementPlanLine2."Unit of Measure Code":=ProcurementPlanLine."Unit of Measure Code";
        ProcurementPlanLine2."Unit Cost":=ProcurementPlanLine."Unit Cost";
        ProcurementPlanLine2."Category Code":=ProcurementPlanLine."Category Code";
        ProcurementPlanLine2.INSERT;
    end;

    procedure ConsolidateProcurementPlan(ProcurementPlanNoFilter: Code[128];PlanPeriod: Code[20];TotalBudgetedAmount: Decimal)
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
        ProcurementPlanLinePrev: Record "Procurement Plan Line";
        ProcurementPlanNo: Code[20];
    begin
        ProgressWindow.OPEN('Consolidating Items..\'+
                            'Progress       @1@@@@@@@@@@');

        CreateConsolidatedProcurementPlanHeader(PlanPeriod,TotalBudgetedAmount,ProcurementPlanNo);

        IF ProcurementPlanNo<>'' THEN BEGIN
            LineNo:=0;
            TotalRecords:=0;

            ProcurementPlanLine.RESET;
            ProcurementPlanLine.SETFILTER("Document No.",ProcurementPlanNoFilter);
            ProcurementPlanLine.SETCURRENTKEY(Description);
            TotalRecords := ProcurementPlanLine.COUNT;

            IF ProcurementPlanLine.FINDSET THEN BEGIN
              REPEAT
                IF (ProcurementPlanLinePrev.Description <> ProcurementPlanLine.Description) THEN BEGIN
                  ProcessedRecords += 1;
                  LineNo:=LineNo+1000;

                  SLEEP(1000);
                  ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
                  CreateConsolidatedProcurementPlanLine(ProcurementPlanLine,ProcurementPlanNo,LineNo);
                END;
                ProcurementPlanLinePrev := ProcurementPlanLine;
              UNTIL ProcurementPlanLine.NEXT=0;
            END;
        END;
        ProgressWindow.CLOSE;

        ComputingTotalFigures(ProcurementPlanNoFilter,ProcurementPlanNo);
    end;

    procedure ComputingTotalFigures(ProcurementPlanNoFilter: Code[128];ProcurementPlanNo: Code[20])
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
        CumQuantity: Decimal;
        CumTotalCost: Decimal;
        CumQuantitySem1: Decimal;
        CumQuantitySem2: Decimal;
        CumQuantitySem3: Decimal;
        CumTotalCostSem1: Decimal;
        CumTotalCostSem2: Decimal;
        CumTotalCostSem3: Decimal;
    begin
        ProgressWindow.OPEN('Computing Totals..\'+
                            'Progress       @1@@@@@@@@@@');

        ProcessedRecords:=0;
        TotalRecords:=0;

        ProcurementPlanLine.RESET;
        ProcurementPlanLine.SETRANGE("Document No.",ProcurementPlanNo);
        TotalRecords:=ProcurementPlanLine.COUNT;
        IF ProcurementPlanLine.FINDSET THEN BEGIN
          REPEAT
            ProcessedRecords+=1;
            CalculateTotals(ProcurementPlanLine,ProcurementPlanNoFilter,CumQuantity,CumTotalCost,CumQuantitySem1,CumQuantitySem2,CumQuantitySem3,
                            CumTotalCostSem1,CumTotalCostSem2,CumTotalCostSem3);
            SLEEP(1000);
            ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);

            ProcurementPlanLine.Quantity:=CumQuantity;
            ProcurementPlanLine."Total Cost":=CumTotalCost;
            ProcurementPlanLine."Quantity (1st Sem)":=CumQuantitySem1;
            ProcurementPlanLine."Quantity (2nd Sem)":=CumQuantitySem2;
            ProcurementPlanLine."Quantity (3rd Sem)":=CumQuantitySem3;
            ProcurementPlanLine."Total Cost (1st Sem)":=CumTotalCostSem1;
            ProcurementPlanLine."Total Cost (2nd Sem)":=CumTotalCostSem2;
            ProcurementPlanLine."Total Cost (3rd Sem)":=CumTotalCostSem3;
            IF CumQuantity=(CumQuantitySem1+CumQuantitySem2+CumQuantitySem3) THEN
              ProcurementPlanLine.Balanced:=TRUE;
            ProcurementPlanLine.MODIFY;
          UNTIL ProcurementPlanLine.NEXT=0;
        END;
        ProgressWindow.CLOSE;
    end;

    local procedure CalculateTotals(ProcurementPlanLine: Record "Procurement Plan Line";ProcurementPlanNoFilter: Code[128];var CumQuantity: Decimal;var CumTotalCost: Decimal;var CumQuantitySem1: Decimal;var CumQuantitySem2: Decimal;var CumQuantitySem3: Decimal;var CumTotalCostSem1: Decimal;var CumTotalCostSem2: Decimal;var CumTotalCostSem3: Decimal)
    var
        ProcurementPlanLine2: Record "Procurement Plan Line";
    begin
        CumQuantity:=0;
        CumTotalCost:=0;

        CumQuantitySem1:=0;
        CumQuantitySem2:=0;
        CumQuantitySem3:=0;

        CumTotalCostSem1:=0;
        CumTotalCostSem2:=0;
        CumTotalCostSem3:=0;

        ProcurementPlanLine2.RESET;
        ProcurementPlanLine2.SETFILTER("Document No.",ProcurementPlanNoFilter);
        ProcurementPlanLine2.SETRANGE(Description,ProcurementPlanLine.Description);
        ProcurementPlanLine2.CALCSUMS(Quantity,"Total Cost","Quantity (1st Sem)","Quantity (2nd Sem)","Quantity (3rd Sem)","Total Cost (1st Sem)","Total Cost (2nd Sem)","Total Cost (3rd Sem)");

        CumQuantity:=ProcurementPlanLine2.Quantity;
        CumTotalCost:=ProcurementPlanLine2."Total Cost";

        CumQuantitySem1:=ProcurementPlanLine2."Quantity (1st Sem)";
        CumQuantitySem2:=ProcurementPlanLine2."Quantity (2nd Sem)";
        CumQuantitySem3:=ProcurementPlanLine2."Quantity (3rd Sem)";

        CumTotalCostSem1:=ProcurementPlanLine2."Total Cost (1st Sem)";
        CumTotalCostSem2:=ProcurementPlanLine2."Total Cost (2nd Sem)";
        CumTotalCostSem3:=ProcurementPlanLine2."Total Cost (3rd Sem)";
    end;

    procedure GetProcurementPlanLines(PurchaseReqLine: Record "Purchase Req Line")
    var
        ProcurementPlanHeader: Record "Procurement Plan Header";
        ProcurementPlanLine: Record "Procurement Plan Line";
        PurchaseRequisitionHeader: Record "Purchase Req Header";
        PurchaseRequsitionLine: Record "Purchase Req Line";
        ProcurementPlanItemList: Page "Procurement Plan Item List";
        LineNo: Integer;
        CurrentSemester: Integer;
        PlanPeriod: Code[20];
        ProcurementPlanCategory: Record  "Procurement Plan Category";
    begin
        PurchaseRequisitionHeader.GET(PurchaseReqLine."No.");
        GetActiveProcurementPlanPeriod(PlanPeriod,CurrentSemester);

        ProcurementPlanHeader.RESET;
        ProcurementPlanHeader.SETRANGE("Document Type",ProcurementPlanHeader."Document Type"::"Departmental Plan");
        ProcurementPlanHeader.SETRANGE("Department Code",PurchaseRequisitionHeader.Department);
        ProcurementPlanHeader.SETRANGE("Plan Period",PlanPeriod);
        ProcurementPlanHeader.SETRANGE(Status,ProcurementPlanHeader.Status::Approved);
        IF ProcurementPlanHeader.FINDFIRST THEN;

        ProcurementPlanLine.RESET;
        ProcurementPlanLine.SETRANGE("Document Type",ProcurementPlanLine."Document Type"::"Departmental Plan");
        ProcurementPlanLine.SETRANGE("Document No.",ProcurementPlanHeader."No.");
        IF CurrentSemester=1 THEN
          ProcurementPlanLine.SETFILTER("Quantity Rem. (1st Sem)",'>0');
        IF CurrentSemester=2 THEN
          ProcurementPlanLine.SETFILTER("Quantity Rem. (2nd Sem)",'>0');
        IF CurrentSemester=3 THEN BEGIN
          ProcurementPlanLine.SETFILTER("Quantity Rem. (3rd Sem)",'>0');
        END;

        LineNo:=0;
        CLEAR(ProcurementPlanItemList);
        ProcurementPlanItemList.SETTABLEVIEW(ProcurementPlanLine);
        ProcurementPlanItemList.SETRECORD(ProcurementPlanLine);
        ProcurementPlanItemList.LOOKUPMODE(TRUE);
        IF ProcurementPlanItemList.RUNMODAL=ACTION::LookupOK THEN BEGIN
          ProcurementPlanItemList.GETRECORD(ProcurementPlanLine);
          ProcurementPlanLine.SETRANGE(Select,TRUE);
          IF ProcurementPlanLine.FINDSET THEN BEGIN
            REPEAT
              LineNo:=LineNo+1000;
              ProcurementPlanCategory.GET(ProcurementPlanLine."Category Code");
              PurchaseReqLine.INIT;
              PurchaseReqLine."Procurement Plan No.":=ProcurementPlanLine."Document No.";
              PurchaseReqLine.Specification:=ProcurementPlanCategory.Description;
              PurchaseReqLine.Type:=ProcurementPlanCategory."Item Type";
              PurchaseReqLine."Procurement Plan Line No.":=ProcurementPlanLine."Line No.";
              PurchaseReqLine."Line No.":=LineNo;
              PurchaseReqLine.Description:=ProcurementPlanLine.Description;
              PurchaseReqLine."Estimated Cost":=ProcurementPlanLine."Unit Cost";
              PurchaseReqLine."Unit Direct Cost":=ProcurementPlanLine."Unit Cost";
              PurchaseReqLine."Total Cost":=ProcurementPlanLine."Total Cost (1st Sem)";
              PurchaseReqLine."Unit of Measure":=ProcurementPlanLine."Unit of Measure Code";
              IF CurrentSemester=1 THEN BEGIN
                PurchaseReqLine.Qty:=ProcurementPlanLine."Quantity Rem. (1st Sem)";
                PurchaseReqLine."Total Allocation":=ProcurementPlanLine."Unit Cost"*ProcurementPlanLine."Quantity Rem. (1st Sem)";
              END;
              IF CurrentSemester=2 THEN BEGIN
                PurchaseReqLine.Qty:=ProcurementPlanLine."Quantity Rem. (2nd Sem)"+ProcurementPlanLine."Quantity Rem. (1st Sem)";
                PurchaseReqLine."Total Allocation":=ProcurementPlanLine."Unit Cost"*ProcurementPlanLine."Quantity Rem. (2nd Sem)";
              END;
              IF CurrentSemester=3 THEN BEGIN
                PurchaseReqLine.Qty:=ProcurementPlanLine."Quantity Rem. (3rd Sem)";
                PurchaseReqLine."Total Allocation":=ProcurementPlanLine."Unit Cost"*ProcurementPlanLine."Quantity Rem. (3rd Sem)";
              END;
              IF PurchaseReqLine.INSERT THEN BEGIN
                ProcurementPlanLine.Select:=FALSE;
                IF CurrentSemester=1 THEN
                  ProcurementPlanLine."Quantity Rem. (1st Sem)":=0;
                IF CurrentSemester=2 THEN
                  ProcurementPlanLine."Quantity Rem. (2nd Sem)":=0;
                IF CurrentSemester=3 THEN
                  ProcurementPlanLine."Quantity Rem. (3rd Sem)":=0;
                ProcurementPlanLine.MODIFY;
              END;

            UNTIL ProcurementPlanLine.NEXT=0;
          END;
        END;
    end;

    procedure CarryOverProcurementPlanQuantities(PlanPeriod: Code[20])
    var
        ProcurementPlanHeader: Record "Procurement Plan Header";
        ProcurementPlanLine: Record "Procurement Plan Line";
        CurrentSemester: Integer;
    begin
        GetActiveProcurementPlanPeriod(PlanPeriod,CurrentSemester);

        ProcessedRecords:=0;
        TotalRecords:=0;

        ProcurementPlanHeader.RESET;
        ProcurementPlanHeader.SETRANGE("Plan Period",PlanPeriod);
        ProcurementPlanHeader.SETRANGE(Status,ProcurementPlanHeader.Status::Approved);
        ProcurementPlanHeader.SETRANGE("Document Type",ProcurementPlanHeader."Document Type"::"Departmental Plan");
        IF ProcurementPlanHeader.FINDSET THEN BEGIN
          ProgressWindow.OPEN('Carrying Over Quantities..@1@@@@@@@@@@'+
                              'Period.                   #2##########'+
                              'Plan No.                  #3##########'+
                              'Department                #4##########');
          TotalRecords:=ProcurementPlanHeader.COUNT;
          REPEAT
            ProcessedRecords += 1;
            ProgressWindow.UPDATE(1,(ProcessedRecords / TotalRecords * 10000) DIV 1);
            ProgressWindow.UPDATE(2,PlanPeriod);
            ProgressWindow.UPDATE(3,ProcurementPlanHeader."No.");
            ProgressWindow.UPDATE(4,ProcurementPlanHeader."Department Code");
            SLEEP(1000);

            ProcurementPlanLine.SETRANGE("Document No.",ProcurementPlanHeader."No.");
            ProcurementPlanLine.SETRANGE("Document Type",ProcurementPlanHeader."Document Type");
            IF ProcurementPlanLine.FINDSET THEN BEGIN
              REPEAT
                IF CurrentSemester=2 THEN  BEGIN
                  ProcurementPlanLine."Quantity Rem. (2nd Sem)":=ProcurementPlanLine."Quantity Rem. (2nd Sem)"+ProcurementPlanLine."Quantity Rem. (1st Sem)";
                  ProcurementPlanLine."Quantity Rem. (1st Sem)":=0;
                END;
                IF CurrentSemester=3 THEN BEGIN
                  ProcurementPlanLine."Quantity Rem. (3rd Sem)":=ProcurementPlanLine."Quantity Rem. (3rd Sem)"+ProcurementPlanLine."Quantity Rem. (2nd Sem)";
                  ProcurementPlanLine."Quantity Rem. (2nd Sem)":=0
                END;
                ProcurementPlanLine.MODIFY;
              UNTIL ProcurementPlanLine.NEXT=0;
            END;
          UNTIL ProcurementPlanHeader.NEXT=0;
          ProgressWindow.CLOSE;
        END;
    end;

    procedure GetActiveProcurementPlanPeriod(var PlanPeriod: Code[20];var CurrentSemester: Integer)
    var
        ProcurementPlanPeriod: Record "Procurement Plan Period";
    begin
        ProcurementPlanPeriod.RESET;
    //TOOD    ProcurementPlanPeriod.SETRANGE(Active,TRUE);
        IF ProcurementPlanPeriod.FINDFIRST THEN BEGIN
          PlanPeriod:=ProcurementPlanPeriod.Code;
      //TODO    CurrentSemester:=ProcurementPlanPeriod."Current Semester";
        END;
    end;
}

