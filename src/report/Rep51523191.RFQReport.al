

report 51523191 "RFQ Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/RFQ Report.rdlc';

    dataset
    {
        dataitem("RFQ Header"; "RFQ Header")
        {
            RequestFilterFields = "No.";
            column(CompanyAddr1; CompanyAddr[1])
            {
            }
            column(CompanyAddr2; CompanyAddr[2])
            {
            }
            column(CompanyAddr3; CompanyAddr[3])
            {
            }
            column(CompanyAddr4; CompanyAddr[4])
            {
            }
            column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
            {
            }
            column(CompanyInfoFaxNo; CompanyInfo."Fax No.")
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(DocumentType_RFQHeader; "RFQ Header"."Document Type")
            {
            }
            column(No_RFQHeader; "RFQ Header"."No.")
            {
            }
            column(YourReference_RFQHeader; "RFQ Header"."Your Reference")
            {
            }
            column(ShiptoCode_RFQHeader; "RFQ Header"."Ship-to Code")
            {
            }
            column(ShiptoName_RFQHeader; "RFQ Header"."Ship-to Name")
            {
            }
            column(ShiptoName2_RFQHeader; "RFQ Header"."Ship-to Name 2")
            {
            }
            column(ShiptoAddress_RFQHeader; "RFQ Header"."Ship-to Address")
            {
            }
            column(ShiptoAddress2_RFQHeader; "RFQ Header"."Ship-to Address 2")
            {
            }
            column(ShiptoCity_RFQHeader; "RFQ Header"."Ship-to City")
            {
            }
            column(ShiptoContact_RFQHeader; "RFQ Header"."Ship-to Contact")
            {
            }
            column(ExpectedOpeningDate_RFQHeader; "RFQ Header"."Expected Opening Date")
            {
            }
            column(PostingDate_RFQHeader; "RFQ Header"."Posting Date")
            {
            }
            column(ExpectedClosingDate_RFQHeader; "RFQ Header"."Expected Closing Date")
            {
            }
            column(PostingDescription_RFQHeader; "RFQ Header"."Posting Description")
            {
            }
            column(PaymentTermsCode_RFQHeader; "RFQ Header"."Payment Terms Code")
            {
            }
            column(DueDate_RFQHeader; "RFQ Header"."Due Date")
            {
            }
            column(PaymentDiscount_RFQHeader; "RFQ Header"."Payment Discount %")
            {
            }
            column(PmtDiscountDate_RFQHeader; "RFQ Header"."Pmt. Discount Date")
            {
            }
            column(ShipmentMethodCode_RFQHeader; "RFQ Header"."Shipment Method Code")
            {
            }
            column(LocationCode_RFQHeader; "RFQ Header"."Location Code")
            {
            }
            column(ShortcutDimension1Code_RFQHeader; "RFQ Header"."Shortcut Dimension 1 Code")
            {
            }
            column(ShortcutDimension2Code_RFQHeader; "RFQ Header"."Shortcut Dimension 2 Code")
            {
            }
            column(VendorPostingGroup_RFQHeader; "RFQ Header"."Vendor Posting Group")
            {
            }
            column(CurrencyCode_RFQHeader; "RFQ Header"."Currency Code")
            {
            }
            column(CurrencyFactor_RFQHeader; "RFQ Header"."Currency Factor")
            {
            }
            column(PricesIncludingVAT_RFQHeader; "RFQ Header"."Prices Including VAT")
            {
            }
            column(InvoiceDiscCode_RFQHeader; "RFQ Header"."Invoice Disc. Code")
            {
            }
            column(LanguageCode_RFQHeader; "RFQ Header"."Language Code")
            {
            }
            column(PurchaserCode_RFQHeader; "RFQ Header"."Purchaser Code")
            {
            }
            column(OrderClass_RFQHeader; "RFQ Header"."Order Class")
            {
            }
            column(Comment_RFQHeader; "RFQ Header".Comment)
            {
            }
            column(NoPrinted_RFQHeader; "RFQ Header"."No. Printed")
            {
            }
            column(OnHold_RFQHeader; "RFQ Header"."On Hold")
            {
            }
            column(AppliestoDocType_RFQHeader; "RFQ Header"."Applies-to Doc. Type")
            {
            }
            column(AppliestoDocNo_RFQHeader; "RFQ Header"."Applies-to Doc. No.")
            {
            }
            column(BalAccountNo_RFQHeader; "RFQ Header"."Bal. Account No.")
            {
            }
            column(Receive_RFQHeader; "RFQ Header".Receive)
            {
            }
            column(Invoice_RFQHeader; "RFQ Header".Invoice)
            {
            }
            column(Amount_RFQHeader; "RFQ Header".Amount)
            {
            }
            column(AmountIncludingVAT_RFQHeader; "RFQ Header"."Amount Including VAT")
            {
            }
            column(ReceivingNo_RFQHeader; "RFQ Header"."Receiving No.")
            {
            }
            column(PostingNo_RFQHeader; "RFQ Header"."Posting No.")
            {
            }
            column(LastReceivingNo_RFQHeader; "RFQ Header"."Last Receiving No.")
            {
            }
            column(LastPostingNo_RFQHeader; "RFQ Header"."Last Posting No.")
            {
            }
            column(ReasonCode_RFQHeader; "RFQ Header"."Reason Code")
            {
            }
            column(GenBusPostingGroup_RFQHeader; "RFQ Header"."Gen. Bus. Posting Group")
            {
            }
            column(TransactionType_RFQHeader; "RFQ Header"."Transaction Type")
            {
            }
            column(TransportMethod_RFQHeader; "RFQ Header"."Transport Method")
            {
            }
            column(VATCountryRegionCode_RFQHeader; "RFQ Header"."VAT Country/Region Code")
            {
            }
            column(ShiptoPostCode_RFQHeader; "RFQ Header"."Ship-to Post Code")
            {
            }
            column(ShiptoCounty_RFQHeader; "RFQ Header"."Ship-to County")
            {
            }
            column(ShiptoCountryRegionCode_RFQHeader; "RFQ Header"."Ship-to Country/Region Code")
            {
            }
            column(BalAccountType_RFQHeader; "RFQ Header"."Bal. Account Type")
            {
            }
            column(OrderAddressCode_RFQHeader; "RFQ Header"."Order Address Code")
            {
            }
            column(EntryPoint_RFQHeader; "RFQ Header"."Entry Point")
            {
            }
            column(Correction_RFQHeader; "RFQ Header".Correction)
            {
            }
            column(DocumentDate_RFQHeader; "RFQ Header"."Document Date")
            {
            }
            column(Area_RFQHeader; "RFQ Header".Area)
            {
            }
            column(TransactionSpecification_RFQHeader; "RFQ Header"."Transaction Specification")
            {
            }
            column(PaymentMethodCode_RFQHeader; "RFQ Header"."Payment Method Code")
            {
            }
            column(NoSeries_RFQHeader; "RFQ Header"."No. Series")
            {
            }
            column(PostingNoSeries_RFQHeader; "RFQ Header"."Posting No. Series")
            {
            }
            column(ReceivingNoSeries_RFQHeader; "RFQ Header"."Receiving No. Series")
            {
            }
            column(TaxAreaCode_RFQHeader; "RFQ Header"."Tax Area Code")
            {
            }
            column(TaxLiable_RFQHeader; "RFQ Header"."Tax Liable")
            {
            }
            column(VATBusPostingGroup_RFQHeader; "RFQ Header"."VAT Bus. Posting Group")
            {
            }
            column(AppliestoID_RFQHeader; "RFQ Header"."Applies-to ID")
            {
            }
            column(VATBaseDiscount_RFQHeader; "RFQ Header"."VAT Base Discount %")
            {
            }
            column(Status_RFQHeader; "RFQ Header".Status)
            {
            }
            column(InvoiceDiscountCalculation_RFQHeader; "RFQ Header"."Invoice Discount Calculation")
            {
            }
            column(InvoiceDiscountValue_RFQHeader; "RFQ Header"."Invoice Discount Value")
            {
            }
            column(SendICDocument_RFQHeader; "RFQ Header"."Send IC Document")
            {
            }
            column(ICStatus_RFQHeader; "RFQ Header"."IC Status")
            {
            }
            column(BuyfromICPartnerCode_RFQHeader; "RFQ Header"."Buy-from IC Partner Code")
            {
            }
            column(PaytoICPartnerCode_RFQHeader; "RFQ Header"."Pay-to IC Partner Code")
            {
            }
            column(ICDirection_RFQHeader; "RFQ Header"."IC Direction")
            {
            }
            column(QuoteNo_RFQHeader; "RFQ Header"."Quote No.")
            {
            }
            column(NoofArchivedVersions_RFQHeader; "RFQ Header"."No. of Archived Versions")
            {
            }
            column(DocNoOccurrence_RFQHeader; "RFQ Header"."Doc. No. Occurrence")
            {
            }
            column(CampaignNo_RFQHeader; "RFQ Header"."Campaign No.")
            {
            }
            column(BuyfromContactNo_RFQHeader; "RFQ Header"."Buy-from Contact No.")
            {
            }
            column(PaytoContactNo_RFQHeader; "RFQ Header"."Pay-to Contact No.")
            {
            }
            column(ResponsibilityCenter_RFQHeader; "RFQ Header"."Responsibility Center")
            {
            }
            column(CompletelyReceived_RFQHeader; "RFQ Header"."Completely Received")
            {
            }
            column(PostingfromWhseRef_RFQHeader; "RFQ Header"."Posting from Whse. Ref.")
            {
            }
            column(LocationFilter_RFQHeader; "RFQ Header"."Location Filter")
            {
            }
            column(RequestedReceiptDate_RFQHeader; "RFQ Header"."Requested Receipt Date")
            {
            }
            column(PromisedReceiptDate_RFQHeader; "RFQ Header"."Promised Receipt Date")
            {
            }
            column(LeadTimeCalculation_RFQHeader; "RFQ Header"."Lead Time Calculation")
            {
            }
            column(InboundWhseHandlingTime_RFQHeader; "RFQ Header"."Inbound Whse. Handling Time")
            {
            }
            column(DateFilter_RFQHeader; "RFQ Header"."Date Filter")
            {
            }
            column(ReturnShipmentNo_RFQHeader; "RFQ Header"."Return Shipment No.")
            {
            }
            column(ReturnShipmentNoSeries_RFQHeader; "RFQ Header"."Return Shipment No. Series")
            {
            }
            column(Ship_RFQHeader; "RFQ Header".Ship)
            {
            }
            column(LastReturnShipmentNo_RFQHeader; "RFQ Header"."Last Return Shipment No.")
            {
            }
            column(AssignedUserID_RFQHeader; "RFQ Header"."Assigned User ID")
            {
            }
            column(Copied_RFQHeader; "RFQ Header".Copied)
            {
            }
            column(DebitNote_RFQHeader; "RFQ Header"."Debit Note")
            {
            }
            column(Quotation_RFQHeader; "RFQ Header".Quotation)
            {
            }
            column(Cancelled_RFQHeader; "RFQ Header".Cancelled)
            {
            }
            column(CancelledBy_RFQHeader; "RFQ Header"."Cancelled By")
            {
            }
            column(CancelledDate_RFQHeader; "RFQ Header"."Cancelled Date")
            {
            }
            column(DocApprovalType_RFQHeader; "RFQ Header".DocApprovalType)
            {
            }
            column(ProcurementTypeCode_RFQHeader; "RFQ Header"."Procurement Type Code")
            {
            }
            column(CreatedBy_RFQHeader; "RFQ Header"."Created By")
            {
            }
            column(DateReceived_RFQHeader; "RFQ Header"."Date Received")
            {
            }
            column(TimeReceived_RFQHeader; "RFQ Header"."Time Received")
            {
            }
            column(BizTalkPurchaseQuote_RFQHeader; "RFQ Header"."BizTalk Purchase Quote")
            {
            }
            column(BizTalkPurchOrderCnfmn_RFQHeader; "RFQ Header"."BizTalk Purch. Order Cnfmn.")
            {
            }
            column(BizTalkPurchaseInvoice_RFQHeader; "RFQ Header"."BizTalk Purchase Invoice")
            {
            }
            column(BizTalkPurchaseReceipt_RFQHeader; "RFQ Header"."BizTalk Purchase Receipt")
            {
            }
            column(BizTalkPurchaseCreditMemo_RFQHeader; "RFQ Header"."BizTalk Purchase Credit Memo")
            {
            }
            column(DateSent_RFQHeader; "RFQ Header"."Date Sent")
            {
            }
            column(TimeSent_RFQHeader; "RFQ Header"."Time Sent")
            {
            }
            column(BizTalkRequestforPurchQte_RFQHeader; "RFQ Header"."BizTalk Request for Purch. Qte")
            {
            }
            column(BizTalkPurchaseOrder_RFQHeader; "RFQ Header"."BizTalk Purchase Order")
            {
            }
            column(VendorQuoteNo_RFQHeader; "RFQ Header"."Vendor Quote No.")
            {
            }
            column(BizTalkDocumentSent_RFQHeader; "RFQ Header"."BizTalk Document Sent")
            {
            }
            dataitem("RFQ Lines"; "RFQ Lines")
            {
                DataItemLink = "Document No." = FIELD("No.");
                column(DocumentType_RFQLines; "RFQ Lines"."Document Type")
                {
                }
                column(BuyfromVendorNo_RFQLines; "RFQ Lines"."Buy-from Vendor No.")
                {
                }
                column(DocumentNo_RFQLines; "RFQ Lines"."Document No.")
                {
                }
                column(LineNo_RFQLines; "RFQ Lines"."Line No.")
                {
                }
                column(Type_RFQLines; "RFQ Lines".Type)
                {
                }
                column(No_RFQLines; "RFQ Lines"."No.")
                {
                }
                column(LocationCode_RFQLines; "RFQ Lines"."Location Code")
                {
                }
                column(PostingGroup_RFQLines; "RFQ Lines"."Posting Group")
                {
                }
                column(ExpectedReceiptDate_RFQLines; "RFQ Lines"."Expected Receipt Date")
                {
                }
                column(Description_RFQLines; "RFQ Lines".Description)
                {
                }
                column(Description2_RFQLines; "RFQ Lines"."Description 2")
                {
                }
                column(UnitofMeasure_RFQLines; "RFQ Lines"."Unit of Measure")
                {
                }
                column(Quantity_RFQLines; "RFQ Lines".Quantity)
                {
                }
                column(OutstandingQuantity_RFQLines; "RFQ Lines"."Outstanding Quantity")
                {
                }
                column(QtytoInvoice_RFQLines; "RFQ Lines"."Qty. to Invoice")
                {
                }
                column(QtytoReceive_RFQLines; "RFQ Lines"."Qty. to Receive")
                {
                }
                column(DirectUnitCost_RFQLines; "RFQ Lines"."Direct Unit Cost")
                {
                }
                column(UnitCostLCY_RFQLines; "RFQ Lines"."Unit Cost (LCY)")
                {
                }
                column(VAT_RFQLines; "RFQ Lines"."VAT %")
                {
                }
                column(LineDiscount_RFQLines; "RFQ Lines"."Line Discount %")
                {
                }
                column(LineDiscountAmount_RFQLines; "RFQ Lines"."Line Discount Amount")
                {
                }
                column(Amount_RFQLines; "RFQ Lines".Amount)
                {
                }
                column(AmountIncludingVAT_RFQLines; "RFQ Lines"."Amount Including VAT")
                {
                }
                column(UnitPriceLCY_RFQLines; "RFQ Lines"."Unit Price (LCY)")
                {
                }
                column(AllowInvoiceDisc_RFQLines; "RFQ Lines"."Allow Invoice Disc.")
                {
                }
                column(GrossWeight_RFQLines; "RFQ Lines"."Gross Weight")
                {
                }
                column(NetWeight_RFQLines; "RFQ Lines"."Net Weight")
                {
                }
                column(UnitsperParcel_RFQLines; "RFQ Lines"."Units per Parcel")
                {
                }
                column(UnitVolume_RFQLines; "RFQ Lines"."Unit Volume")
                {
                }
                column(AppltoItemEntry_RFQLines; "RFQ Lines"."Appl.-to Item Entry")
                {
                }
                column(ShortcutDimension1Code_RFQLines; "RFQ Lines"."Shortcut Dimension 1 Code")
                {
                }
                column(ShortcutDimension2Code_RFQLines; "RFQ Lines"."Shortcut Dimension 2 Code")
                {
                }
                column(JobNo_RFQLines; "RFQ Lines"."Job No.")
                {
                }
                column(IndirectCost_RFQLines; "RFQ Lines"."Indirect Cost %")
                {
                }
                column(OutstandingAmount_RFQLines; "RFQ Lines"."Outstanding Amount")
                {
                }
                column(QtyRcdNotInvoiced_RFQLines; "RFQ Lines"."Qty. Rcd. Not Invoiced")
                {
                }
                column(AmtRcdNotInvoiced_RFQLines; "RFQ Lines"."Amt. Rcd. Not Invoiced")
                {
                }
                column(QuantityReceived_RFQLines; "RFQ Lines"."Quantity Received")
                {
                }
                column(QuantityInvoiced_RFQLines; "RFQ Lines"."Quantity Invoiced")
                {
                }
                column(ReceiptNo_RFQLines; "RFQ Lines"."Receipt No.")
                {
                }
                column(ReceiptLineNo_RFQLines; "RFQ Lines"."Receipt Line No.")
                {
                }
                column(Profit_RFQLines; "RFQ Lines"."Profit %")
                {
                }
                column(PaytoVendorNo_RFQLines; "RFQ Lines"."Pay-to Vendor No.")
                {
                }
                column(InvDiscountAmount_RFQLines; "RFQ Lines"."Inv. Discount Amount")
                {
                }
                column(VendorItemNo_RFQLines; "RFQ Lines"."Vendor Item No.")
                {
                }
                column(SalesOrderNo_RFQLines; "RFQ Lines"."Sales Order No.")
                {
                }
                column(SalesOrderLineNo_RFQLines; "RFQ Lines"."Sales Order Line No.")
                {
                }
                column(DropShipment_RFQLines; "RFQ Lines"."Drop Shipment")
                {
                }
                column(GenBusPostingGroup_RFQLines; "RFQ Lines"."Gen. Bus. Posting Group")
                {
                }
                column(GenProdPostingGroup_RFQLines; "RFQ Lines"."Gen. Prod. Posting Group")
                {
                }
                column(VATCalculationType_RFQLines; "RFQ Lines"."VAT Calculation Type")
                {
                }
                column(TransactionType_RFQLines; "RFQ Lines"."Transaction Type")
                {
                }
                column(TransportMethod_RFQLines; "RFQ Lines"."Transport Method")
                {
                }
                column(AttachedtoLineNo_RFQLines; "RFQ Lines"."Attached to Line No.")
                {
                }
                column(EntryPoint_RFQLines; "RFQ Lines"."Entry Point")
                {
                }
                column(Area_RFQLines; "RFQ Lines".Area)
                {
                }
                column(TransactionSpecification_RFQLines; "RFQ Lines"."Transaction Specification")
                {
                }
                column(TaxAreaCode_RFQLines; "RFQ Lines"."Tax Area Code")
                {
                }
                column(TaxLiable_RFQLines; "RFQ Lines"."Tax Liable")
                {
                }
                column(TaxGroupCode_RFQLines; "RFQ Lines"."Tax Group Code")
                {
                }
                column(UseTax_RFQLines; "RFQ Lines"."Use Tax")
                {
                }
                column(VATBusPostingGroup_RFQLines; "RFQ Lines"."VAT Bus. Posting Group")
                {
                }
                column(VATProdPostingGroup_RFQLines; "RFQ Lines"."VAT Prod. Posting Group")
                {
                }
                column(CurrencyCode_RFQLines; "RFQ Lines"."Currency Code")
                {
                }
                column(OutstandingAmountLCY_RFQLines; "RFQ Lines"."Outstanding Amount (LCY)")
                {
                }
                column(AmtRcdNotInvoicedLCY_RFQLines; "RFQ Lines"."Amt. Rcd. Not Invoiced (LCY)")
                {
                }
                column(ReservedQuantity_RFQLines; "RFQ Lines"."Reserved Quantity")
                {
                }
                column(BlanketOrderNo_RFQLines; "RFQ Lines"."Blanket Order No.")
                {
                }
                column(BlanketOrderLineNo_RFQLines; "RFQ Lines"."Blanket Order Line No.")
                {
                }
                column(VATBaseAmount_RFQLines; "RFQ Lines"."VAT Base Amount")
                {
                }
                column(UnitCost_RFQLines; "RFQ Lines"."Unit Cost")
                {
                }
                column(SystemCreatedEntry_RFQLines; "RFQ Lines"."System-Created Entry")
                {
                }
                column(LineAmount_RFQLines; "RFQ Lines"."Line Amount")
                {
                }
                column(VATDifference_RFQLines; "RFQ Lines"."VAT Difference")
                {
                }
                column(InvDiscAmounttoInvoice_RFQLines; "RFQ Lines"."Inv. Disc. Amount to Invoice")
                {
                }
                column(VATIdentifier_RFQLines; "RFQ Lines"."VAT Identifier")
                {
                }
                column(ICPartnerRefType_RFQLines; "RFQ Lines"."IC Partner Ref. Type")
                {
                }
                column(ICPartnerReference_RFQLines; "RFQ Lines"."IC Partner Reference")
                {
                }
                column(Prepayment_RFQLines; "RFQ Lines"."Prepayment %")
                {
                }
                column(PrepmtLineAmount_RFQLines; "RFQ Lines"."Prepmt. Line Amount")
                {
                }
                column(PrepmtAmtInv_RFQLines; "RFQ Lines"."Prepmt. Amt. Inv.")
                {
                }
                column(PrepmtAmtInclVAT_RFQLines; "RFQ Lines"."Prepmt. Amt. Incl. VAT")
                {
                }
                column(PrepaymentAmount_RFQLines; "RFQ Lines"."Prepayment Amount")
                {
                }
                column(PrepmtVATBaseAmt_RFQLines; "RFQ Lines"."Prepmt. VAT Base Amt.")
                {
                }
                column(PrepaymentVAT_RFQLines; "RFQ Lines"."Prepayment VAT %")
                {
                }
                column(PrepmtVATCalcType_RFQLines; "RFQ Lines"."Prepmt. VAT Calc. Type")
                {
                }
                column(PrepaymentVATIdentifier_RFQLines; "RFQ Lines"."Prepayment VAT Identifier")
                {
                }
                column(PrepaymentTaxAreaCode_RFQLines; "RFQ Lines"."Prepayment Tax Area Code")
                {
                }
                column(PrepaymentTaxLiable_RFQLines; "RFQ Lines"."Prepayment Tax Liable")
                {
                }
                column(PrepaymentTaxGroupCode_RFQLines; "RFQ Lines"."Prepayment Tax Group Code")
                {
                }
                column(PrepmtAmttoDeduct_RFQLines; "RFQ Lines"."Prepmt Amt to Deduct")
                {
                }
                column(PrepmtAmtDeducted_RFQLines; "RFQ Lines"."Prepmt Amt Deducted")
                {
                }
                column(PrepaymentLine_RFQLines; "RFQ Lines"."Prepayment Line")
                {
                }
                column(PrepmtAmountInvInclVAT_RFQLines; "RFQ Lines"."Prepmt. Amount Inv. Incl. VAT")
                {
                }
                column(PrepmtAmountInvLCY_RFQLines; "RFQ Lines"."Prepmt. Amount Inv. (LCY)")
                {
                }
                column(ICPartnerCode_RFQLines; "RFQ Lines"."IC Partner Code")
                {
                }
                column(PrepaymentVATDifference_RFQLines; "RFQ Lines"."Prepayment VAT Difference")
                {
                }
                column(PrepmtVATDifftoDeduct_RFQLines; "RFQ Lines"."Prepmt VAT Diff. to Deduct")
                {
                }
                column(PrepmtVATDiffDeducted_RFQLines; "RFQ Lines"."Prepmt VAT Diff. Deducted")
                {
                }
                column(JobTaskNo_RFQLines; "RFQ Lines"."Job Task No.")
                {
                }
                column(JobLineType_RFQLines; "RFQ Lines"."Job Line Type")
                {
                }
                column(JobUnitPrice_RFQLines; "RFQ Lines"."Job Unit Price")
                {
                }
                column(JobTotalPrice_RFQLines; "RFQ Lines"."Job Total Price")
                {
                }
                column(JobLineAmount_RFQLines; "RFQ Lines"."Job Line Amount")
                {
                }
                column(JobLineDiscountAmount_RFQLines; "RFQ Lines"."Job Line Discount Amount")
                {
                }
                column(JobLineDiscount_RFQLines; "RFQ Lines"."Job Line Discount %")
                {
                }
                column(JobUnitPriceLCY_RFQLines; "RFQ Lines"."Job Unit Price (LCY)")
                {
                }
                column(JobTotalPriceLCY_RFQLines; "RFQ Lines"."Job Total Price (LCY)")
                {
                }
                column(JobLineAmountLCY_RFQLines; "RFQ Lines"."Job Line Amount (LCY)")
                {
                }
                column(JobLineDiscAmountLCY_RFQLines; "RFQ Lines"."Job Line Disc. Amount (LCY)")
                {
                }
                column(JobCurrencyFactor_RFQLines; "RFQ Lines"."Job Currency Factor")
                {
                }
                column(JobCurrencyCode_RFQLines; "RFQ Lines"."Job Currency Code")
                {
                }
                column(ProdOrderNo_RFQLines; "RFQ Lines"."Prod. Order No.")
                {
                }
                column(VariantCode_RFQLines; "RFQ Lines"."Variant Code")
                {
                }
                column(BinCode_RFQLines; "RFQ Lines"."Bin Code")
                {
                }
                column(QtyperUnitofMeasure_RFQLines; "RFQ Lines"."Qty. per Unit of Measure")
                {
                }
                column(UnitofMeasureCode_RFQLines; "RFQ Lines"."Unit of Measure Code")
                {
                }
                column(QuantityBase_RFQLines; "RFQ Lines"."Quantity (Base)")
                {
                }
                column(OutstandingQtyBase_RFQLines; "RFQ Lines"."Outstanding Qty. (Base)")
                {
                }
                column(QtytoInvoiceBase_RFQLines; "RFQ Lines"."Qty. to Invoice (Base)")
                {
                }
                column(QtytoReceiveBase_RFQLines; "RFQ Lines"."Qty. to Receive (Base)")
                {
                }
                column(QtyRcdNotInvoicedBase_RFQLines; "RFQ Lines"."Qty. Rcd. Not Invoiced (Base)")
                {
                }
                column(QtyReceivedBase_RFQLines; "RFQ Lines"."Qty. Received (Base)")
                {
                }
                column(QtyInvoicedBase_RFQLines; "RFQ Lines"."Qty. Invoiced (Base)")
                {
                }
                column(ReservedQtyBase_RFQLines; "RFQ Lines"."Reserved Qty. (Base)")
                {
                }
                column(FAPostingDate_RFQLines; "RFQ Lines"."FA Posting Date")
                {
                }
                column(FAPostingType_RFQLines; "RFQ Lines"."FA Posting Type")
                {
                }
                column(DepreciationBookCode_RFQLines; "RFQ Lines"."Depreciation Book Code")
                {
                }
                column(SalvageValue_RFQLines; "RFQ Lines"."Salvage Value")
                {
                }
                column(DepruntilFAPostingDate_RFQLines; "RFQ Lines"."Depr. until FA Posting Date")
                {
                }
                column(DeprAcquisitionCost_RFQLines; "RFQ Lines"."Depr. Acquisition Cost")
                {
                }
                column(MaintenanceCode_RFQLines; "RFQ Lines"."Maintenance Code")
                {
                }
                column(InsuranceNo_RFQLines; "RFQ Lines"."Insurance No.")
                {
                }
                column(BudgetedFANo_RFQLines; "RFQ Lines"."Budgeted FA No.")
                {
                }
                column(DuplicateinDepreciationBook_RFQLines; "RFQ Lines"."Duplicate in Depreciation Book")
                {
                }
                column(UseDuplicationList_RFQLines; "RFQ Lines"."Use Duplication List")
                {
                }
                column(ResponsibilityCenter_RFQLines; "RFQ Lines"."Responsibility Center")
                {
                }
                column(CrossReferenceNo_RFQLines; "RFQ Lines"."Cross-Reference No.")
                {
                }
                column(UnitofMeasureCrossRef_RFQLines; "RFQ Lines"."Unit of Measure (Cross Ref.)")
                {
                }
                column(CrossReferenceType_RFQLines; "RFQ Lines"."Cross-Reference Type")
                {
                }
                column(CrossReferenceTypeNo_RFQLines; "RFQ Lines"."Cross-Reference Type No.")
                {
                }
                column(ItemCategoryCode_RFQLines; "RFQ Lines"."Item Category Code")
                {
                }
                column(Nonstock_RFQLines; "RFQ Lines".Nonstock)
                {
                }
                column(PurchasingCode_RFQLines; "RFQ Lines"."Purchasing Code")
                {
                }
                column(ProductGroupCode_RFQLines; "RFQ Lines"."Product Group Code")
                {
                }
                column(SpecialOrder_RFQLines; "RFQ Lines"."Special Order")
                {
                }
                column(SpecialOrderSalesNo_RFQLines; "RFQ Lines"."Special Order Sales No.")
                {
                }
                column(SpecialOrderSalesLineNo_RFQLines; "RFQ Lines"."Special Order Sales Line No.")
                {
                }
                column(WhseOutstandingQtyBase_RFQLines; "RFQ Lines"."Whse. Outstanding Qty. (Base)")
                {
                }
                column(CompletelyReceived_RFQLines; "RFQ Lines"."Completely Received")
                {
                }
                column(RequestedReceiptDate_RFQLines; "RFQ Lines"."Requested Receipt Date")
                {
                }
                column(PromisedReceiptDate_RFQLines; "RFQ Lines"."Promised Receipt Date")
                {
                }
                column(LeadTimeCalculation_RFQLines; "RFQ Lines"."Lead Time Calculation")
                {
                }
                column(InboundWhseHandlingTime_RFQLines; "RFQ Lines"."Inbound Whse. Handling Time")
                {
                }
                column(PlannedReceiptDate_RFQLines; "RFQ Lines"."Planned Receipt Date")
                {
                }
                column(OrderDate_RFQLines; "RFQ Lines"."Order Date")
                {
                }
                column(AllowItemChargeAssignment_RFQLines; "RFQ Lines"."Allow Item Charge Assignment")
                {
                }
                column(QtytoAssign_RFQLines; "RFQ Lines"."Qty. to Assign")
                {
                }
                column(QtyAssigned_RFQLines; "RFQ Lines"."Qty. Assigned")
                {
                }
                column(ReturnQtytoShip_RFQLines; "RFQ Lines"."Return Qty. to Ship")
                {
                }
                column(ReturnQtytoShipBase_RFQLines; "RFQ Lines"."Return Qty. to Ship (Base)")
                {
                }
                column(ReturnQtyShippedNotInvd_RFQLines; "RFQ Lines"."Return Qty. Shipped Not Invd.")
                {
                }
                column(RetQtyShpdNotInvdBase_RFQLines; "RFQ Lines"."Ret. Qty. Shpd Not Invd.(Base)")
                {
                }
                column(ReturnShpdNotInvd_RFQLines; "RFQ Lines"."Return Shpd. Not Invd.")
                {
                }
                column(ReturnShpdNotInvdLCY_RFQLines; "RFQ Lines"."Return Shpd. Not Invd. (LCY)")
                {
                }
                column(ReturnQtyShipped_RFQLines; "RFQ Lines"."Return Qty. Shipped")
                {
                }
                column(ReturnQtyShippedBase_RFQLines; "RFQ Lines"."Return Qty. Shipped (Base)")
                {
                }
                column(ReturnShipmentNo_RFQLines; "RFQ Lines"."Return Shipment No.")
                {
                }
                column(ReturnShipmentLineNo_RFQLines; "RFQ Lines"."Return Shipment Line No.")
                {
                }
                column(ReturnReasonCode_RFQLines; "RFQ Lines"."Return Reason Code")
                {
                }
                column(Committed_RFQLines; "RFQ Lines".Committed)
                {
                }
                column(ExpenseCode_RFQLines; "RFQ Lines"."Expense Code")
                {
                }
                column(AssetNo_RFQLines; "RFQ Lines"."Asset No.")
                {
                }
                column(Specifications_RFQLines; "RFQ Lines".Specifications)
                {
                }
                column(LowestQuotePrice_RFQLines; "RFQ Lines"."Lowest Quote Price")
                {
                }
                column(VendorSelected_RFQLines; "RFQ Lines"."Vendor Selected")
                {
                }
                column(RequisitionNo_RFQLines; "RFQ Lines"."Requisition No")
                {
                }
                column(RequisitionLineNo_RFQLines; "RFQ Lines"."Requisition LineNo")
                {
                }
                column(RoutingNo_RFQLines; "RFQ Lines"."Routing No.")
                {
                }
                column(OperationNo_RFQLines; "RFQ Lines"."Operation No.")
                {
                }
                column(WorkCenterNo_RFQLines; "RFQ Lines"."Work Center No.")
                {
                }
                column(Finished_RFQLines; "RFQ Lines".Finished)
                {
                }
                column(ProdOrderLineNo_RFQLines; "RFQ Lines"."Prod. Order Line No.")
                {
                }
                column(OverheadRate_RFQLines; "RFQ Lines"."Overhead Rate")
                {
                }
                column(MPSOrder_RFQLines; "RFQ Lines"."MPS Order")
                {
                }
                column(PlanningFlexibility_RFQLines; "RFQ Lines"."Planning Flexibility")
                {
                }
                column(SafetyLeadTime_RFQLines; "RFQ Lines"."Safety Lead Time")
                {
                }
                column(RoutingReferenceNo_RFQLines; "RFQ Lines"."Routing Reference No.")
                {
                }
                column(serialno_; serialno)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    serialno += 1;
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

    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(Picture);
        FormatAddr.GetCompanyAddr('', RespCenter, CompanyInfo, CompanyAddr);
    end;

    var
        CompanyInfo: Record 79;
        FormatAddr: Codeunit "Format Address";
        CompanyAddr: array[8] of Text[50];
        RespCenter: Record 5714;
        serialno: Integer;

    local procedure FormatAddressFields(var PurchaseHeader: Record 38)
    begin

        // FormatAddr.PurchHeaderBuyFrom(BuyFromAddr,PurchaseHeader);
        // IF PurchaseHeader."Buy-from Vendor No." <> PurchaseHeader."Pay-to Vendor No." THEN
        //  FormatAddr.PurchHeaderPayTo(VendAddr,PurchaseHeader);
        // FormatAddr.PurchHeaderShipTo(ShipToAddr,PurchaseHeader);
    end;
}

