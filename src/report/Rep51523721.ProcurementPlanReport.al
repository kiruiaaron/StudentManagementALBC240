report 51523721 "Procurement Plan Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Procurement Plan Report.rdlc';

    dataset
    {
        dataitem(DataItem1000000000;"Procurement Plan Header")
        {
            DataItemTableView = SORTING("No.")
                                ORDER(Ascending);
            RequestFilterFields = "No.";
            column(No_ProcurementPlanHeader;"No.")
            {
            }
            column(DepartmentCode_ProcurementPlanHeader;"Department Code")
            {
            }
            column(CampusCode_ProcurementPlanHeader;"Campus Code")
            {
            }
            column(BudgetCode_ProcurementPlanHeader;"Budget Code")
            {
            }
            column(Description_ProcurementPlanHeader;Description)
            {
            }
            column(PlanPeriod_ProcurementPlanHeader;"Plan Period")
            {
            }
            column(CreatedBy_ProcurementPlanHeader;"Created By")
            {
            }
            column(CreatedDate_ProcurementPlanHeader;"Created Date")
            {
            }
            column(NoSeries_ProcurementPlanHeader;"No. Series")
            {
            }
            column(Status_ProcurementPlanHeader;Status)
            {
            }
            column(TotalBudgetedAmount_ProcurementPlanHeader;"Total Budgeted Amount")
            {
            }
            dataitem(DataItem1000000012;"Procurement Plan Line")
            {
                DataItemLink = "Document No."=FIELD("No.");
                DataItemTableView = SORTING("Document Type","Document No.","Department Code","Line No.")
                                    ORDER(Ascending);
                column(DocumentNo_ProcurementPlanLine;"Document No.")
                {
                }
                column(LineNo_ProcurementPlanLine;"Line No.")
                {
                }
                column(Description_ProcurementPlanLine;Description)
                {
                }
                column(Quantity_ProcurementPlanLine;Quantity)
                {
                }
                column(UnitCost_ProcurementPlanLine;"Unit Cost")
                {
                }
                column(TotalCost_ProcurementPlanLine;"Total Cost")
                {
                }
                column(DepartmentCode_ProcurementPlanLine;"Department Code")
                {
                }
                column(UnitofMeasureCode_ProcurementPlanLine;"Unit of Measure Code")
                {
                }
                column(CategoryCode_ProcurementPlanLine;"Category Code")
                {
                }
                column(Quantity1stSem_ProcurementPlanLine;"Quantity (1st Sem)")
                {
                }
                column(Quantity2ndSem_ProcurementPlanLine;"Quantity (2nd Sem)")
                {
                }
                column(Quantity3rdSem_ProcurementPlanLine;"Quantity (3rd Sem)")
                {
                }
                column(TotalCost1stSem_ProcurementPlanLine;"Total Cost (1st Sem)")
                {
                }
                column(TotalCost2ndSem_ProcurementPlanLine;"Total Cost (2nd Sem)")
                {
                }
                column(TotalCost3rdSem_ProcurementPlanLine;"Total Cost (3rd Sem)")
                {
                }
                column(Balanced_ProcurementPlanLine;Balanced)
                {
                }
                column(DocumentType_ProcurementPlanLine;"Document Type")
                {
                }
                column(Select_ProcurementPlanLine;Select)
                {
                }
                column(QuantityRemaining_ProcurementPlanLine;"Quantity Remaining")
                {
                }
                column(QuantityRem1stSem_ProcurementPlanLine;"Quantity Rem. (1st Sem)")
                {
                }
                column(QuantityRem2ndSem_ProcurementPlanLine;"Quantity Rem. (2nd Sem)")
                {
                }
                column(QuantityRem3rdSem_ProcurementPlanLine;"Quantity Rem. (3rd Sem)")
                {
                }
                column(CategoryDescription;UPPERCASE(ProcurementPlanCategory.Description))
                {
                }
                column(CategoryType;ProcurementPlanCategory.Type)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    ProcurementPlanCategory.GET("Category Code");
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ProcurementPlanCategory: Record  "Procurement Plan Category";
}

