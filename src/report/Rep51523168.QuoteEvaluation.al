
report 51523168 "Quote Evaluation"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Quote Evaluation.rdlc';

    dataset
    {
        dataitem("RFQ Lines"; "RFQ Lines")
        {
            column(Description_PurchaseReqLine; "RFQ Lines".Description)
            {
            }
            column(No_PurchaseReqLine; "RFQ Lines"."Document No.")
            {
            }
            column(CompanyInformationPicture; CompanyInformation.Picture)
            {
            }
            column(TypeNo_PurchaseReqLine; "RFQ Lines"."No.")
            {
            }
            column(Qty_PurchaseReqLine; "RFQ Lines".Quantity)
            {
            }
            column(Cost_1; Cost[1])
            {
            }
            column(Cost_2; Cost[2])
            {
            }
            column(Cost_3; Cost[3])
            {
            }
            column(Cost_4; Cost[4])
            {
            }
            column(Cost_5; Cost[5])
            {
            }
            column(Cost_6; Cost[6])
            {
            }
            column(Cost_7; Cost[7])
            {
            }
            column(Cost_8; Cost[8])
            {
            }
            column(Cost_9; Cost[9])
            {
            }
            column(Cost_10; Cost[10])
            {
            }
            column(Vendor_1; Vendor[1])
            {
            }
            column(Vendor_2; Vendor[2])
            {
            }
            column(Vendor_3; Vendor[3])
            {
            }
            column(Vendor_4; Vendor[4])
            {
            }
            column(Vendor_5; Vendor[5])
            {
            }
            column(Vendor_6; Vendor[6])
            {
            }
            column(Vendor_7; Vendor[7])
            {
            }
            column(Vendor_8; Vendor[8])
            {
            }
            column(Vendor_9; Vendor[9])
            {
            }
            column(Vendor_10; Vendor[10])
            {
            }
            column(VendorName_1; VendorName[1])
            {
            }
            column(VendorName_2; VendorName[2])
            {
            }
            column(VendorName_3; VendorName[3])
            {
            }
            column(VendorName_4; VendorName[4])
            {
            }
            column(VendorName_5; VendorName[5])
            {
            }
            column(VendorName_6; VendorName[6])
            {
            }
            column(VendorName_7; VendorName[7])
            {
            }
            column(VendorName_8; VendorName[8])
            {
            }
            column(VendorName_9; VendorName[9])
            {
            }
            column(VendorName_10; VendorName[10])
            {
            }
            column(VAT_RFQLines; "RFQ Lines"."VAT %")
            {
            }
            column(AmountIncludingVAT_RFQLines; "RFQ Lines"."Amount Including VAT")
            {
            }
            column(VATBaseAmount_RFQLines; "RFQ Lines"."VAT Base Amount")
            {
            }

            trigger OnAfterGetRecord()
            begin
                i := 0;
                CLEAR(Cost);
                CLEAR(Vendor);
                CLEAR(VendorName);
                VendorSelection.RESET;
                VendorSelection.SETRANGE(RFQ, "RFQ Lines"."Document No.");
                IF VendorSelection.FINDFIRST THEN
                    REPEAT
                        i := i + 1;
                        Vendor[i] := VendorSelection."Vendor No";
                        VendorName[i] := VendorSelection."Vendor Name";
                        /*PurchaseHeader.RESET;
                        PurchaseHeader.SETRANGE("Document Type",PurchaseHeader."Document Type"::Quote);
                        PurchaseHeader.SETRANGE("No.",VendorSelection."Quote No");
                        IF PurchaseHeader.FINDFIRST THEN
                          BEGIN*/
                        PurchaseLine.SETRANGE("Document Type", PurchaseLine."Document Type"::Quote);
                        PurchaseLine.SETRANGE("Document No.", VendorSelection."Quote No");
                        PurchaseLine.SETRANGE("Line No.", "RFQ Lines"."Line No.");
                        // PurchaseLine.SETRANGE("No.","RFQ Lines"."No.");
                        IF PurchaseLine.FINDFIRST THEN
                            Cost[i] := "RFQ Lines".Quantity * PurchaseLine."Direct Unit Cost";

                    UNTIL VendorSelection.NEXT = 0;

            end;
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

