

report 51523170 "Store Requisition"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Store Requisition.rdlc';

    dataset
    {
        dataitem("Store Requisition"; "Store Requisition")
        {
            column(CompanyInformationPicture; CompanyInformation.Picture)
            {
            }
            column(No_StoreRequisition; "Store Requisition"."No.")
            {
            }
            column(DateRequisitioned_StoreRequisition; "Store Requisition"."Date Requisitioned")
            {
            }
            column(DateRequired_StoreRequisition; "Store Requisition"."Date Required")
            {
            }
            column(RequisitionedBy_StoreRequisition; "Store Requisition"."Requisitioned By")
            {
            }
            dataitem("Store Requisition Lines"; "Store Requisition Lines")
            {
                DataItemLink = "No." = FIELD("No.");
                column(No_StoreRequisitionLines; "Store Requisition Lines"."No.")
                {
                }
                column(Type_StoreRequisitionLines; "Store Requisition Lines".Type)
                {
                }
                column(TypeNo_StoreRequisitionLines; "Store Requisition Lines"."Type No.")
                {
                }
                column(Description_StoreRequisitionLines; "Store Requisition Lines".Description)
                {
                }
                column(Purpose_StoreRequisitionLines; "Store Requisition Lines".Purpose)
                {
                }
                column(Qty_StoreRequisitionLines; "Store Requisition Lines".Qty)
                {
                }
                column(UnitofMeasure_StoreRequisitionLines; "Store Requisition Lines"."Unit of Measure")
                {
                }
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

    trigger OnInitReport()
    begin
        CompanyInformation.GET;
        CompanyInformation.CALCFIELDS(Picture);
    end;

    var
        VendorSelection: Record "Vendor Selection";
        PurchaseHeader: Record 38;
        PurchaseLine: Record 39;
        Cost: array[100] of Decimal;
        Vendor: array[100] of Code[10];
        VendorName: array[100] of Text;
        CompanyInformation: Record 79;
        i: Integer;
}

