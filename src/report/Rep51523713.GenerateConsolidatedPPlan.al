report 51523713 "Generate Consolidated P-Plan"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number=FILTER(1..));

            trigger OnAfterGetRecord()
            begin
                IF ProcurementPlanPeriod='' THEN
                  ERROR(Error000);

                IF ConsolidatedPlanAlreadyExist(ProcurementPlanPeriod) THEN
                  ERROR(STRSUBSTNO(Error001,ProcurementPlanPeriod));

                ProcurementPlanHeader.RESET;
                ProcurementPlanHeader.SETRANGE("Document Type",ProcurementPlanHeader."Document Type"::"Departmental Plan");
                ProcurementPlanHeader.SETRANGE("Plan Period",ProcurementPlanPeriod);
                ProcurementPlanHeader.SETRANGE(Status,ProcurementPlanHeader.Status::Approved);
                IF ProcurementPlanHeader.FINDSET THEN BEGIN
                  REPEAT
                    ProcurementPlanNoFilter:=ProcurementPlanNoFilter+'|'+ProcurementPlanHeader."No.";
                    TotalBudgetedAmount:=ProcurementPlanHeader."Total Budgeted Amount";
                  UNTIL ProcurementPlanHeader.NEXT=0;

                END;
            end;

            trigger OnPostDataItem()
            var
                i: Integer;
            begin
                ProcurementPlanNoFilter := DELCHR(ProcurementPlanNoFilter,'<','|');
                ConsolidatePlan(ProcurementPlanNoFilter,ProcurementPlanPeriod);
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE(Number,1,1);
                TotalBudgetedAmount:=0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PlanPeriod;ProcurementPlanPeriod)
                {
                    Caption = 'Plan Period';
                  //todo  LookupPageID = "Procurement Plan Periods";
                 //todo   TableRelation = "Procurement Plan Period" WHERE (Active=FILTER(true));
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ProcurementPlanHeader: Record "Procurement Plan Header";
        ProcurementPlanPeriod: Code[10];
        i: Integer;
        TotalBudgetedAmount: Decimal;
     //todo   Procurement: Codeunit Semester;
        ProcurementPlanNo: Code[20];
        LineNo: Integer;
        ProcurementPlanNoFilter: Code[128];
        ProgressWindow: Dialog;
        Error000: Label 'Please select Procurement Plan Period';
        Error001: Label 'Consolidated Procurement Plan for %1 already exist';

    local procedure ConsolidatePlan(ProcurementPlanNoFilter: Code[128];PlanPeriod: Code[20])
    var
        ProcurementPlanLine: Record "Procurement Plan Line";
        ProcurementPlanLinePrev: Record "Procurement Plan Line";
    begin
     //todo   Procurement.ConsolidateProcurementPlan(ProcurementPlanNoFilter,PlanPeriod,TotalBudgetedAmount);
    end;

    local procedure ConsolidatedPlanAlreadyExist(ProcurementPlanPeriod: Code[20]): Boolean
    begin
        ProcurementPlanHeader.SETRANGE("Document Type",ProcurementPlanHeader."Document Type"::"Consolidated Plan");
        ProcurementPlanHeader.SETRANGE("Plan Period",ProcurementPlanPeriod);
        EXIT(ProcurementPlanHeader.FINDFIRST);
    end;
}

