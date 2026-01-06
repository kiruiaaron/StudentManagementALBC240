report 51523722 "Carry Over P-Plan Quantities"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {
            DataItemTableView = SORTING(Number)
                                ORDER(Ascending);

            trigger OnAfterGetRecord()
            begin
             //todo   ProcurementManagement.CarryOverProcurementPlanQuantities(ProcurementPlanPeriod);
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE(Number,1);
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
                 //todo   LookupPageID = "Procurement Plan Periods";
                   //todo TableRelation = "Procurement Plan Period" WHERE (Active=FILTER(true));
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
      //todo  ProcurementManagement: Codeunit Semester;
        ProcurementPlanPeriod: Code[20];
}

