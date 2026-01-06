

page 51523300 "CBSL IT Role Center"
{
    PageType = RoleCenter;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                part("IT Operations Activities"; "IT Operations Activities")
                {
                }
                systempart(Outlook; Outlook)
                {
                }
            }
            group("  ")
            {
                part("My Job Queue"; "My Job Queue")
                {
                    Visible = true;
                }
                systempart(MyNotes; MyNotes)
                {
                }
                part("Copy Profile"; "Copy Profile")
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("wip mn")
            {
                Caption = 'wip mn';
                RunObject = Page 5904;
            }
            action("Customer/Item Sales")
            {
                Caption = 'Customer/Item Sales';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Report 113;
            }
        }
        area(embedding)
        {
            action("Chart of Accounts")
            {
                Caption = 'Chart of Accounts';
                Image = ChartOfAccounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Chart of Accounts";
            }
            action("Bank Accounts")
            {
                Caption = 'Bank Accounts';
                Image = BankAccount;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "Bank Account List";
            }
            action(Customer)
            {
                Caption = 'Customers';
                Image = Customer;
                RunObject = Page "Customer List";
            }
            action(Vendor)
            {
                Caption = 'Vendors';
                //TODO RunObject = Page "Vendor List";
            }
            action("Fixed Asset")
            {
                Caption = 'Fixed Asset';
                RunObject = Page "Fixed Asset List";
            }
        }
        area(sections)
        {
            group("Job Queue")
            {
                Caption = 'Job Queue';
                Image = Setup;
                action("<Page 672>")
                {
                    Caption = 'Job Queues';
                    RunObject = Page "Job Queue Entries";
                }
                action("Job Queue Entries")
                {
                    Caption = 'Job Queue Entries';
                    RunObject = Page "Job Queue Entries";
                }
                action("Job Queue Category List")
                {
                    Caption = 'Job Queue Category List';
                    RunObject = Page "Job Queue Category List";
                }
                action("Job Queue Log Entries")
                {
                    Caption = 'Job Queue Log Entries';
                    RunObject = Page "Job Queue Log Entries";
                }
            }
            group(Accounts)
            {
                Caption = 'Accounts';
                Image = CashFlow;
            }
            group(Setup)
            {
                Caption = 'Setup';
                Image = Setup;
                action("Payment Terms")
                {
                    Caption = 'Payment Terms';
                    RunObject = Page 4;
                }
                action("Payment Method")
                {
                    Caption = 'Payment Method';
                    RunObject = Page 427;
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    RunObject = Page Dimensions;
                }
                action("Journal Templates")
                {
                    Caption = 'Journal Templates';
                    RunObject = Page 101;
                }
                action("No. Series")
                {
                    Caption = 'No. Series';
                    RunObject = Page "No. Series";
                }
                action("General Posting Setup")
                {
                    Caption = 'General Posting Setup';
                    RunObject = Page 314;
                }
                action("Customer Posting Group")
                {
                    Caption = 'Customer Posting Group';
                    RunObject = Page 110;
                }
                action("Vendor Posting Groups")
                {
                    Caption = 'Vendor Posting Groups';
                    RunObject = Page 111;
                }
                action("Fixed Assets Posting Group")
                {
                    Caption = 'Fixed Assets Posting Group';
                    RunObject = Page 5613;
                }
                action("Bank Posting Group")
                {
                    Caption = 'Bank Posting Group';
                    RunObject = Page "Bank Account Posting Groups";
                }
                action("Vat Posting Setup")
                {
                    Caption = 'Vat Posting Setup';
                    RunObject = Page 472;
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = FiledPosted;
                action(Customers)
                {
                    Caption = 'Customers';
                    Image = Customer;
                    RunObject = Page "Customer List";
                }
                action(Contacts)
                {
                    Caption = 'Contacts';
                    Image = PostedShipment;
                    RunObject = Page 5052;
                }
                action("Sales Quotes")
                {
                    Caption = 'Sales Quotes';
                    RunObject = Page 45;
                    RunPageView = WHERE("Document Type" = FILTER(Quote));
                }
                action("Sales Orders (Retail)")
                {
                    Caption = 'Sales Orders (Retail)';
                    RunObject = Page 9305;
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                action("Posted SaleS Invoices")
                {
                    Caption = 'Posted Sales Invoice';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memo")
                {
                    Caption = 'Posted Sales Credit Memo';
                    RunObject = Page "Posted Sales Credit Memos";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Image = Vendor;
                  //TODO  RunObject = Page "Vendor List";
                }
                action("Local Purchase Orders")
                {
                    Caption = 'Local Purchase Orders';
                    RunObject = Page 53;
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                action("Posted Sales Shipment")
                {
                    Caption = 'Posted Sales Shipment';
                    RunObject = Page 142;
                }
                action("Posted Sales Invoice")
                {
                    Caption = 'Posted Sales Invoice';
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Service Shipments")
                {
                    Caption = 'Posted Service Shipments';
                    RunObject = Page 5974;
                }
                action("Posted Service Invoices")
                {
                    Caption = 'Posted Service Invoices';
                    RunObject = Page 5977;
                }
                action("Posted Service Credit Memos")
                {
                    Caption = 'Posted Service Credit Memos';
                    RunObject = Page 5971;
                }
                action("Posted Return Receipt")
                {
                    Caption = 'Posted Return Receipt';
                    RunObject = Page 6662;
                }
                action("Posted Purchase Return Shipments")
                {
                    Caption = 'Posted Purchase Return Shipments';
                //TODO    RunObject = Page "Posted Return Shipments";
                }
                action("Posted Transfer Shipments")
                {
                    Caption = 'Posted Transfer Shipments';
                    RunObject = Page 5752;
                }
                action("Posted Transfer Receipts")
                {
                    Caption = 'Posted Transfer Receipts';
                    RunObject = Page 5753;
                }
                action("Posted Purchase Receipts(GRNS)")
                {
                    Caption = 'Posted Purchase Receipts(GRNS)';
                   //TODO RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                  //TODO  RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Purchase Credit Notes")
                {
                    Caption = 'Posted Purchase Credit Notes';
                 //TODO   RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Purchase Order Archives")
                {
                    Caption = 'Purchase Order Archives';
                    RunObject = Page 9347;
                }
                action("Purchase Docs List Archives")
                {
                    Caption = 'Purchase Docs List Archives';
                    RunObject = Page 5166;
                }
                action("Sales Docs List Archives")
                {
                    Caption = 'Sales Docs List Archives';
                    RunObject = Page 5161;
                }
                action(Items)
                {
                    Caption = 'Items';
                   //TODO RunObject = Page "Item List";
                }
            }
            group("Employee Self Service")
            {
                Caption = 'Employee Self Service';
                Image = HumanResources;
                // separator()
                // {
                // }
                // separator()
                // {
                // }
                // separator()
                // {
                // }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
            }
        }
        area(creation)
        {
        }
        area(processing)
        {
            group("&Change Setup")
            {
                Caption = '&Change Setup';
                Image = Setup;
                action("General Journal")
                {
                    Caption = 'General Journal';
                    Image = Journals;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;
                    RunObject = Page "General Journal";
                }
                action("Receiving Journal")
                {
                    Caption = 'Receiving Journal';
                    Image = CashReceiptJournal;
                    Promoted = true;
                    PromotedCategory = Category8;
                    PromotedIsBig = true;
                    RunObject = Page 255;
                }
                action("Job Journal")
                {
                    Caption = 'Job Journal';
                    Image = Journal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 201;
                }
                action("Sales Journals")
                {
                    Caption = 'Sales Journals';
                    Image = Journals;
                    RunObject = Page 253;
                }
                action("Purchases Journal")
                {
                    Caption = 'Purchases Journal';
                    Image = Journals;
                   //TODO RunObject = Page "Purchase Journal";
                }
                action("Payments Journal")
                {
                    Caption = 'Payments Journal';
                    Image = Journals;
                    RunObject = Page 256;
                }
                action("FA G/L Journal")
                {
                    Caption = 'FA G/L Journal';
                    Image = Journal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 5628;
                }
                action("FA Journal")
                {
                    Caption = 'FA Journal';
                    Image = Journal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 5629;
                }
                action("<Page MPESA Journal>")
                {
                    Caption = 'MPESA Journal';
                    Image = Journals;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Other Incidents";
                }
                action("&General Ledger Setup")
                {
                    Caption = '&General Ledger Setup';
                    Image = Setup;
                    RunObject = Page 118;
                }
                action("Sales && Re&ceivables Setup")
                {
                    Caption = 'Sales && Re&ceivables Setup';
                    Image = Setup;
                    RunObject = Page 459;
                }
                action("Purchase && &Payables Setup")
                {
                    Caption = 'Purchase && &Payables Setup';
                    Image = ReceivablesPayablesSetup;
                    RunObject = Page 460;
                }
                action("Fixed &Asset Setup")
                {
                    Caption = 'Fixed &Asset Setup';
                    Image = Setup;
                    RunObject = Page 5607;
                }
                action("Mar&keting Setup")
                {
                    Caption = 'Mar&keting Setup';
                    Image = MarketingSetup;
                    RunObject = Page 5094;
                }
                action("Inve&ntory Setup")
                {
                    Caption = 'Inve&ntory Setup';
                    Image = InventorySetup;
                    RunObject = Page 461;
                }
                action("&Human Resource Setup")
                {
                    Caption = '&Human Resource Setup';
                    Image = HRSetup;
                    RunObject = Page 5233;
                }
                action("C&hange Log Setup")
                {
                    Caption = 'C&hange Log Setup';
                    Image = LogSetup;
                    RunObject = Page 592;
                }
                action("SMTP Mai&l Setup")
                {
                    Caption = 'SMTP Mai&l Setup';
                    Image = MailSetup;
                    //todo RunObject = Page 409;
                }
                action(Jobsetup)
                {
                    Caption = 'Job Qu&eue Setup';
                    Image = JobListSetup;
                    RunObject = Page 672;
                }
            }
            action(Currencies)
            {
                Caption = 'Currencies';
                Image = Currencies;
                Promoted = true;
                PromotedCategory = Category9;
                PromotedIsBig = true;
                RunObject = Page Currencies;
            }
            action("Accounting Periods")
            {
                Caption = 'Accounting Periods';
                Image = AccountingPeriods;
                Promoted = true;
                PromotedCategory = Category9;
                RunObject = Page "Accounting Periods";
            }
            action("Calculate Depreciation")
            {
                Caption = 'Calculate Depreciation';
                Image = DepreciationBooks;
                Promoted = true;
                PromotedCategory = Category9;
                RunObject = Report 5692;
            }
            action("Adjust Cost - Item Entries")
            {
                Caption = 'Adjust Cost - Item Entries';
                Image = AdjustEntries;
                Promoted = true;
                PromotedCategory = Category9;
                RunObject = Report 795;
            }
            action(Registers)
            {
                Caption = 'Registers';
                Image = Register;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
                RunObject = Page "G/L Registers";
            }
            action(Navigate)
            {
                Caption = 'Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
              //TODO  RunObject = Page Navigate;
            }
        }
    }
}

profile "IT Rolecenter"
{
    Description = 'IT Role Center';
    RoleCenter = "CBSL IT Role Center";
    Caption = 'IT Role Center';
}

