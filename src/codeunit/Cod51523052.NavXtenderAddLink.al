
codeunit 51523052 NavXtenderAddLink
{
    // ************************
    // Copyright Notice
    // This objects content is copyright of Insight Works 2016. All rights reserved.
    // 
    // Any redistribution or reproduction of part or all of the contents in any form
    //  without this copyright notice is prohibited.
    // ************************
    // 
    //  <REVISION author="W.Schock" date="11/16/17" version="IW17.11" issue="N/A">
    //    Add support for 'Deposit'.
    //    Add support for 'Posted Deposit'.
    //    Revise grammer in webservice creation message.
    //    Revise grammer in unsupported page message.
    //  </REVISION>


    trigger OnRun()
    var
        ltxtServiceURL: Text;
        ltcServiceName: Label 'NavXtender';
        ltcSoapURL: Label 'Soap Url: %1';
        ltcServiceInstalledMessage: Label 'Web service created. Copy with Ctrl+C. Paste this link into the web service section of the NavXtender Configuration:\\%1';
        //lrecWebService: Record "2000000076";
        ltcServiceInstalledMessage2013: Label 'Web service installed. Please obtain SOAP URL and update the NavXtender configuration with it.';
    begin
        //<IW >
        //  Creates the web service. Used when codeunit is first imported.
        //</IW>

        // lrecWebService.VALIDATE("Object Type", lrecWebService."Object Type"::Codeunit);
        // lrecWebService."Service Name" := ltcServiceName;
        // lrecWebService."Object ID" := CODEUNIT::NavXtenderAddLink;
        // lrecWebService.VALIDATE(Published, TRUE);
        // lrecWebService.INSERT(TRUE);

        // uncomment this for NAV2013R2 and up:
        ltxtServiceURL := GETURL(CLIENTTYPE::SOAP, COMPANYNAME, OBJECTTYPE::Codeunit, CODEUNIT::NavXtenderAddLink);

        IF GUIALLOWED THEN
            IF ltxtServiceURL = '' THEN
                MESSAGE(ltcServiceInstalledMessage2013)
            ELSE
                MESSAGE(ltcServiceInstalledMessage, ltxtServiceURL);
    end;

    var
        ltcGLAccountCard: Label 'G/L Account Card';
        ltcCustomerCard: Label 'Customer Card';
        ltcVendorCard: Label 'Vendor Card';
        ltcItemCard: Label 'Item Card';
        ltcSalesQuote: Label 'Sales Quote';
        ltcSalesOrder: Label 'Sales Order';
        ltcSalesInvoice: Label 'Sales Invoice';
        ltcPurchaseQuote: Label 'Purchase Quote';
        ltcPurchaseOrder: Label 'Purchase Order';
        ltcPurchaseInvoice: Label 'Purchase Invoice';
        ltcResourceCard: Label 'Resource Card';
        ltcJobCard: Label 'Job Card';
        ltcPostedSalesInvoice: Label 'Posted Sales Invoice';
        ltcPostedPurchaseInvoice: Label 'Posted Purchase Invoice';
        ltcBankAccountCard: Label 'Bank Account Card';
        ltcCustomerBankAccountCard: Label 'Customer Bank Account Card';
        ltcVendorBankAccountCard: Label 'Vendor Bank Account Card';
        ltcFinanceChargeTermsCard: Label 'Finance Charge Terms Card';
        ltcCurrencyCard: Label 'Currency Card';
        ltcBlanketSalesOrder: Label 'Blanket Sales Order';
        ltcBlanketPurchaseOrder: Label 'Blanket Purchase Order';
        ltcICGLAccountCard: Label 'IC G/L Account Card';
        ltcICPartnerCard: Label 'IC Partner Card';
        ltcJobQueueEntryCard: Label 'Job Queue Entry Card';
        ltcCashFlowForecastCard: Label 'Cash Flow Forecast Card';
        ltcCashFlowAccountCard: Label 'Cash Flow Account Card';
        ltcAssemblyOrder: Label 'Assembly Order';
        ltcPostedAssemblyOrder: Label 'Posted Assembly Order';
        ltcAssemblyQuote: Label 'Assembly Quote';
        ltcBlanketAssemblyOrder: Label 'Blanket Assembly Order';
        ltcJobTaskCard: Label 'Job Task Card';
        ltcCostTypeCard: Label 'Cost Type Card';
        ltcCostAllocationTargetCard: Label 'Cost Allocation Target Card';
        ltcCostCenterCard: Label 'Cost Center Card';
        ltcCostObjectCard: Label 'Cost Object Card';
        ltcDataExchDefCard: Label 'Data Exchange Definition';
        ltcDataExchLineDefCard: Label 'Line Definitions';
        ltcDataExchMappingCard: Label 'Field Mapping';
        ltcTransformationRuleCard: Label 'Transformation Rule Card';
        ltcPaymentBankAccountCard: Label 'Payment Bank Account Card';
        ltcCustTemplateCard: Label 'Customer Template';
        ltcItemTemplateCard: Label 'Item Template';
        ltcVendorTemplateCard: Label 'Vendor Template';
        ltcCurrExchRateServiceCard: Label 'Currency Exch. Rate Service';
        ltcDeferralTemplateCard: Label 'Deferral Template Card';
        ltcSetupandHelpResourceCard: Label 'Setup and Help Resources';
        ltcO365ItemCard: Label 'Item';
        ltcO365SalesCustomerCard: Label 'Customer';
        ltcO365SalesInvoice: Label 'Draft Invoice';
        ltcO365PostedSalesInvoice: Label 'Sent Invoice';
        ltcContactCard: Label 'Contact Card';
        ltcContactAltAddressCard: Label 'Contact Alt. Address Card';
        ltcCampaignCard: Label 'Campaign Card';
        ltcTodoCard: Label 'To-do Card';
        ltcSalespersonPurchaserCard: Label 'Salesperson/Purchaser Card';
        ltcOpportunityCard: Label 'Opportunity Card';
        ltcSavedSegmentCriteriaCard: Label 'Saved Segment Criteria Card';
        ltcCustomerTemplateCard: Label 'Customer Template Card';
        ltcEmployeeCard: Label 'Employee Card';
        ltcAlternativeAddressCard: Label 'Alternative Address Card';
        ltcCRMSalesOrder: Label 'Microsoft Dynamics CRM Sales Order';
        ltcFixedAssetCard: Label 'Fixed Asset Card';
        ltcDepreciationBookCard: Label 'Depreciation Book Card';
        ltcFAPostingGroupCard: Label 'FA Posting Group Card';
        ltcInsuranceCard: Label 'Insurance Card';
        ltcDepreciationTableCard: Label 'Depreciation Table Card';
        ltcStockkeepingUnitCard: Label 'Stockkeeping Unit Card';
        ltcLocationCard: Label 'Location Card';
        ltcResponsibilityCenterCard: Label 'Responsibility Center Card';
        ltcNonstockItemCard: Label 'Nonstock Item Card';
        ltcItemCategoryCard: Label 'Item Category Card';
        ltcTransferOrder: Label 'Transfer Order';
        ltcSourceDocumentFilterCard: Label 'Source Document Filter Card';
        ltcServiceOrder: Label 'Service Order';
        ltcLoanerCard: Label 'Loaner Card';
        ltcServiceInvoice: Label 'Service Invoice';
        ltcStandardServiceCodeCard: Label 'Standard Service Code Card';
        ltcServiceQuote: Label 'Service Quote';
        ltcPostedServiceInvoice: Label 'Posted Service Invoice';
        ltcServiceItemCard: Label 'Service Item Card';
        ltcServiceContractQuote: Label 'Service Contract Quote';
        ltcSerialNoInformationCard: Label 'Serial No. Information Card';
        ltcLotNoInformationCard: Label 'Lot No. Information Card';
        ltcItemTrackingCodeCard: Label 'Item Tracking Code Card';
        ltcSalesReturnOrder: Label 'Sales Return Order';
        ltcPurchaseReturnOrder: Label 'Purchase Return Order';
        ltcInvtAnalysisViewCard: Label 'Invt. Analysis View Card';
        ltcSalesAnalysisViewCard: Label 'Sales Analysis View Card';
        ltcPurchaseAnalysisViewCard: Label 'Purch. Analysis View Card';
        ltcBaseCalendarCard: Label 'Base Calendar Card';
        ltcConfigPackageCard: Label 'Config. Package Card';
        ltcProfileCard: Label 'Profile Card';
        ltcUserPersonalizationCard: Label 'User Personalization Card';
        ltcUserCard: Label 'User Card';
        ltcDeviceCard: Label 'Device Card';
        ltcSalesOrderInvoice: Label 'Sales Order Invoice';
        ltcInventoryCountCard: Label 'Inventory Count Card';
        ltcWMDMPDAConfigCard: Label 'WMDM PDA Config Card';
        ltcWMDMApplicationCard: Label 'WMDM Application Card';
        ltcDynamicShipCustomsCard: Label 'DynamicShip Customs Card';
        ltcDShipShipmentOptionCard: Label 'DShip Shipment Option Card';
        ltcWorkCenterCard: Label 'Work Center Card';
        ltcMachineCenterCard: Label 'Machine Center Card';
        ltcPlannedProductionOrder: Label 'Planned Production Order';
        ltcFirmPlannedProdOrder: Label 'Firm Planned Prod. Order';
        ltcReleasedProductionOrder: Label 'Released Production Order';
        ltcFinishedProductionOrder: Label 'Finished Production Order';
        ltcSimulatedProductionOrder: Label 'Simulated Production Order';
        ltcRouting: Label 'Routing';
        ltcProductionBOM: Label 'Production BOM';
        ltcUnsupportedCardError: Label 'Drag n'' Drop not supported on %1';
        ltcDeposit: Label 'Deposit';
        ltcPostedDeposit: Label 'Posted Deposit';
        //"********************": ;
        ltcMemoCard: Label 'Memo Card';
        ltcPurchReqCard: Label 'Purchase Req Header';
        ltcImprestCard: Label 'Imprest Requisition Card';
        ltcPaymentVoucherCard: Label 'Payment Voucher Card-Open';
        ltcStoreRequisitionCard: Label 'Store Requisition Card';
        ltcAdmissionHeaderCard: Label 'Admission Form Card';
        ltcHREmployeeReqCard: Label 'Hr Employee Requisition Card';
        ltcHRTrainingApplicationCard: Label 'Hr Training Application Card';
        ltcApplicationFormCard: Label 'Application Form Card';
        ltcRFQCard: Label 'RFQ Card';

    /*  procedure AddLinkToRecord(ptxtPageName: Text; ptxtRecordText: Text; ptxtURL: Text; ptxtDescription: Text)
     var
         lrrRecRef: RecordRef;
         lriRecordID: RecordID;
         ltxtPrimaryKey: Text;
         liTableID: Integer;
         ltcUnsupportedCardError: Label 'Record Links are not supported on %1';
         RFQHeader: Record  "RFQ Header";
     begin
         //<IW >
         //  Converts a Page Name to the corelated Table ID and builds the primary key.
         //  Then calls method to add the link to the record.
         //</IW>

         //assume default key is ptxtRecordText, handle special cards by case
         ltxtPrimaryKey := ptxtRecordText;

         CASE ptxtPageName OF
             ltcCurrencyCard:
                 liTableID := DATABASE::Currency; //4
             ltcFinanceChargeTermsCard:
                 liTableID := DATABASE::"Finance Charge Terms"; //5
             ltcSalespersonPurchaserCard:
                 liTableID := DATABASE::"Salesperson/Purchaser"; //13
             ltcLocationCard:
                 liTableID := DATABASE::Location; //14
             ltcGLAccountCard:
                 liTableID := DATABASE::"G/L Account"; //15
             ltcCustomerCard:
                 liTableID := DATABASE::Customer; //18
                                                  // JKN ---KCAU>>
             ltcMemoCard:
                 liTableID := DATABASE::"Memo Header"; //51523320  ----
             ltcPurchReqCard:
                 liTableID := DATABASE::"Purchase Req Header";
             ltcAdmissionHeaderCard:
                 liTableID := DATABASE::"Admission Form Header";
             ltcApplicationFormCard:
                 liTableID := DATABASE::"Application Form Header";
             ltcStoreRequisitionCard:
                 liTableID := DATABASE::"Store Requistion Header";
             ltcPaymentVoucherCard:
                 liTableID := DATABASE::"Payments Header";
             ltcImprestCard:
                 liTableID := DATABASE::"Imprest Header";
             ltcHREmployeeReqCard:
                 liTableID := DATABASE::"HR Employee Requisitions";
             ltcHRTrainingApplicationCard:
                 liTableID := DATABASE::"HR Training Applications";

            /*  ltcRFQCard:
                 BEGIN
                     liTableID := DATABASE::"RFQ Header"; //38
                     ltxtPrimaryKey := '0,' + ptxtRecordText; //1 = rfq
                 END;
             ltcRFQCard:
                 BEGIN
                     liTableID := DATABASE::"RFQ Header"; //38

                     ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = rfq
                 END;
             ltcRFQCard:
                 BEGIN
                     liTableID := DATABASE::"RFQ Header"; //38
                     ltxtPrimaryKey := '2,' + ptxtRecordText; //1 = rfq
                 END; 
             //<<JKN ---KCAU>>


             ltcO365SalesCustomerCard:
                 liTableID := DATABASE::Customer; //18
             ltcVendorCard:
                 liTableID := DATABASE::Vendor; //23
             ltcItemCard:
                 liTableID := DATABASE::Item;//27
             ltcO365ItemCard:
                 liTableID := DATABASE::Item; //27
             ltcSalesQuote:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Quote
                 END;
             ltcSalesOrder:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Order
                 END;
             ltcSalesInvoice:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Invoice
                 END;
             ltcBlanketSalesOrder:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '4,' + ptxtRecordText; //4 = Blanket Order
                 END;
             ltcO365SalesInvoice:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Invoice
                 END;
             ltcSalesReturnOrder:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '5,' + ptxtRecordText; //5 = Return Order
                 END;
             ltcSalesOrderInvoice:
                 BEGIN
                     liTableID := DATABASE::"Sales Header"; //36
                     ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Order
                 END;
             ltcPurchaseQuote:
                 BEGIN
                     liTableID := DATABASE::"Purchase Header"; //38
                     ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Quote
                 END;
             ltcPurchaseOrder:
                 BEGIN
                     liTableID := DATABASE::"Purchase Header"; //38
                     ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Order
                 END;
             ltcPurchaseInvoice:
                 BEGIN
                     liTableID := DATABASE::"Purchase Header"; //38
                     ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Invoice
                 END;
             ltcBlanketPurchaseOrder:
                 BEGIN
                     liTableID := DATABASE::"Purchase Header"; //38
                     ltxtPrimaryKey := '4,' + ptxtRecordText; //4 = Blanket Order
                 END;
             ltcPurchaseReturnOrder:
                 BEGIN
                     liTableID := DATABASE::"Purchase Header"; //38
                     ltxtPrimaryKey := '5,' + ptxtRecordText; //5 = Return Order
                 END;
             ltcPostedSalesInvoice:
                 liTableID := DATABASE::"Sales Invoice Header"; //112
             ltcO365PostedSalesInvoice:
                 liTableID := DATABASE::"Sales Invoice Header"; //112
             ltcPostedPurchaseInvoice:
                 liTableID := DATABASE::"Purch. Inv. Header"; //122
             ltcResourceCard:
                 liTableID := DATABASE::Resource; //156
             ltcJobCard:
                 BEGIN
                     liTableID := DATABASE::Job; //167
                     ltxtPrimaryKey := '"' + ptxtRecordText + '"';
                 END;
             ltcBankAccountCard:
                 liTableID := DATABASE::"Bank Account"; //270
             ltcPaymentBankAccountCard:
                 liTableID := DATABASE::"Bank Account"; //270
             ltcICGLAccountCard:
                 liTableID := DATABASE::"IC G/L Account"; //410
             ltcICPartnerCard:
                 liTableID := DATABASE::"IC Partner"; //413
             ltcCashFlowForecastCard:
                 liTableID := DATABASE::"Cash Flow Forecast"; //840
             ltcCashFlowAccountCard:
                 liTableID := DATABASE::"Cash Flow Account"; //841
             ltcAssemblyOrder:
                 BEGIN
                     liTableID := DATABASE::"Assembly Header"; //900
                     ltxtPrimaryKey := '1,' + ptxtRecordText;//1 = Order
                 END;
             ltcAssemblyQuote:
                 BEGIN
                     liTableID := DATABASE::"Assembly Header"; //900
                     ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Quote
                 END;
             ltcBlanketAssemblyOrder:
                 BEGIN
                     liTableID := DATABASE::"Assembly Header"; //900
                     ltxtPrimaryKey := '4,' + ptxtRecordText; //4 = Blanket Order
                 END;
             ltcPostedAssemblyOrder:
                 liTableID := DATABASE::"Posted Assembly Header"; //910
             ltcCostTypeCard:
                 liTableID := DATABASE::"Cost Type"; //1103
             ltcCostCenterCard:
                 liTableID := DATABASE::"Cost Center"; //1112
             ltcCostObjectCard:
                 liTableID := DATABASE::"Cost Object"; //1113
                                                       //  ltcDataExchDefCard: liTableID := DATABASE::"Data Exch. Def"; //1222
                                                       //  ltcTransformationRuleCard: liTableID := DATABASE::"Transformation Rule"; //1237
                                                       //  ltcCurrExchRateServiceCard: liTableID := DATABASE::"Curr. Exch. Rate Update Setup"; //1650
                                                       //  ltcDeferralTemplateCard: liTableID := DATABASE::"Deferral Template"; //1700
             ltcContactCard:
                 liTableID := DATABASE::Contact; //5050
             ltcCampaignCard:
                 liTableID := DATABASE::Campaign; //5071
             ltcTodoCard:
                 liTableID := DATABASE::"To-do"; //5080
             ltcOpportunityCard:
                 liTableID := DATABASE::Opportunity; //5092
             ltcSavedSegmentCriteriaCard:
                 liTableID := DATABASE::"Saved Segment Criteria"; //5098 //UNTESTED
             ltcCustomerTemplateCard: */
    //liTableID := DATABASE::"Customer Template"; //5105
    // ltcEmployeeCard:
    //     liTableID := DATABASE::Employee; //5200
    // ltcPlannedProductionOrder:
    //     BEGIN
    //         liTableID := DATABASE::"Production Order"; //5405
    //         ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Planned
    //     END;
    /* ltcFirmPlannedProdOrder:
        BEGIN
            liTableID := DATABASE::"Production Order"; //5405
            ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Firm Planned
        END;
    ltcReleasedProductionOrder:
        BEGIN
            liTableID := DATABASE::"Production Order"; //5405
            ltxtPrimaryKey := '3,' + ptxtRecordText; //3 = Released
        END;
    ltcFinishedProductionOrder:
        BEGIN
            liTableID := DATABASE::"Production Order"; //5405
            ltxtPrimaryKey := '4,' + ptxtRecordText; //4 = Finished
        END;
    ltcSimulatedProductionOrder:
        BEGIN
            liTableID := DATABASE::"Production Order"; //5405
            ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Simulated
        END;
    ltcFixedAssetCard:
        liTableID := DATABASE::"Fixed Asset"; //5600
    ltcFAPostingGroupCard:
        liTableID := DATABASE::"FA Posting Group"; //5606
    ltcDepreciationBookCard:
        liTableID := DATABASE::"Depreciation Book"; //5611
    ltcInsuranceCard:
        liTableID := DATABASE::Insurance; //5628
    ltcDepreciationTableCard:
        liTableID := DATABASE::"Depreciation Table Header"; //5642
    ltcResponsibilityCenterCard:
        liTableID := DATABASE::"Responsibility Center"; //5714
    ltcNonstockItemCard:
        liTableID := DATABASE::"Nonstock Item"; //5718
    ltcItemCategoryCard:
        liTableID := DATABASE::"Item Category"; //5722
    ltcTransferOrder:
        liTableID := DATABASE::"Transfer Header"; //5740
    ltcServiceOrder:
        BEGIN
            liTableID := DATABASE::"Service Header"; //5900
            ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Order
        END;
    ltcServiceInvoice:
        BEGIN
            liTableID := DATABASE::"Service Header"; //5900
            ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Invoice
        END;
    ltcServiceQuote:
        BEGIN
            liTableID := DATABASE::"Service Header"; //5900
            ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Quote
        END;
    ltcLoanerCard:
        liTableID := DATABASE::Loaner; //5913
    ltcServiceItemCard:
        liTableID := DATABASE::"Service Item"; //5940
    ltcPostedServiceInvoice:
        liTableID := DATABASE::"Service Invoice Header"; //5992
    ltcStandardServiceCodeCard:
        liTableID := DATABASE::"Standard Service Code"; //5996
    ltcItemTrackingCodeCard:
        liTableID := DATABASE::"Item Tracking Code"; //6502
    ltcSerialNoInformationCard:
        liTableID := DATABASE::"Serial No. Information"; //6504
    ltcLotNoInformationCard:
        liTableID := DATABASE::"Lot No. Information"; //6505
    ltcInvtAnalysisViewCard:
        BEGIN
            liTableID := DATABASE::"Item Analysis View"; //7152
            ltxtPrimaryKey := '2,' + ptxtRecordText; //2 = Inventory
        END;
    ltcSalesAnalysisViewCard:
        BEGIN
            liTableID := DATABASE::"Item Analysis View"; //7152
            ltxtPrimaryKey := '0,' + ptxtRecordText; //0 = Sales
        END;
    ltcPurchaseAnalysisViewCard:
        BEGIN
            liTableID := DATABASE::"Item Analysis View"; //7152
            ltxtPrimaryKey := '1,' + ptxtRecordText; //1 = Purchase
        END;
    ltcBaseCalendarCard:
        liTableID := DATABASE::"Base Calendar"; //7600
    ltcConfigPackageCard:
        liTableID := DATABASE::"Config. Package"; //8623
    ltcDeposit:
        liTableID := DATABASE::Table10140; //10140
    ltcPostedDeposit:
        liTableID := DATABASE::Table10143; //10143
    ltcWorkCenterCard:
        liTableID := DATABASE::"Work Center"; //99000754
    ltcMachineCenterCard:
        liTableID := DATABASE::"Machine Center"; //99000758
    ltcRouting:
        liTableID := DATABASE::"Routing Header"; //99000763
    ltcProductionBOM:
        liTableID := DATABASE::"Production BOM Header"; //99000771
    ltcDeviceCard:
        liTableID := DATABASE::Device; //2000000130
*/
    //ID instead of table name in case table doesn't exist (will not compile)
    /*  ltcInventoryCountCard:
         liTableID := 23044304; //Inventory Count Header //UNTESTED
     ltcWMDMPDAConfigCard:
         liTableID := 23044504; //WMDM PDA Configuration
     ltcWMDMApplicationCard:
         liTableID := 23044527; //WMDM Application
     ltcDynamicShipCustomsCard:
         liTableID := 23044605; //DynamicShip Customs Header //UNTESTED
     ltcDShipShipmentOptionCard:
         liTableID := 23044608; //DynamicShip Shipment Option
     ELSE
         ERROR(ltcUnsupportedCardError, ptxtPageName);
 END;//case

 LinkToRecord(liTableID, ltxtPrimaryKey, ptxtURL, ptxtDescription);
end;
*//* 
   procedure LinkToRecord(piTableID: Integer; ptxtPrimaryKey: Text; ptxtURL: Text; ptxtDescription: Text)
   var
       lrrRecRef: RecordRef;
       lriRecordID: RecordID;
   begin
       //<IW  >
       //  Adds a link to a record associated with Table ID and primary key.
       //</IW>
       lrrRecRef.OPEN(piTableID, FALSE);
       ptxtPrimaryKey := lrrRecRef.NAME + ': ' + ptxtPrimaryKey;
       EVALUATE(lriRecordID, ptxtPrimaryKey);
       lrrRecRef.GET(lriRecordID);
       lrrRecRef.ADDLINK(ptxtURL, ptxtDescription);
   end; */
}

