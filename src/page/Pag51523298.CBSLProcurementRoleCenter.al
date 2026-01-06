page 51523298 "CBSL Procurement Role Center"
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
                part("Purchase Agent Activities";"Purchase Agent Activities")
                {
                }
                part("My Vendors";"My Vendors")
                {
                }
            }
            group("  ")
            {
                systempart("My Notes";MyNotes)
                {
                }
                part("Purchase Performance";"Purchase Performance")
                {
                }
                // part(;771)
                // {
                //     Visible = false;
                // }
                part("Inventory Performance";"Inventory Performance")
                {
                }
                // part(;772)
                // {
                //     Visible = false;
                // }
                part("Report Inbox Part";"Report Inbox Part")
                {
                }
                part("My Job Queue";"My Job Queue")
                {
                    Visible = false;
                }
                part("My Items";"My Items")
                {
                }
                part("Copy Profile";"Copy Profile")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Vendor - T&op 10 List")
            {
                Caption = 'Vendor - T&op 10 List';
                Image = "Report";
                RunObject = Report 311;
            }
            action("Vendor/&Item Purchases")
            {
                Caption = 'Vendor/&Item Purchases';
                Image = "Report";
                RunObject = Report 313;
            }
            // separator()
            // {
            // }
            action("Inventory - &Availability Plan")
            {
                Caption = 'Inventory - &Availability Plan';
                Image = ItemAvailability;
                RunObject = Report 707;
            }
            action("Inventory &Purchase Orders")
            {
                Caption = 'Inventory &Purchase Orders';
                Image = "Report";
                RunObject = Report 709;
            }
            action("Inventory - &Vendor Purchases")
            {
                Caption = 'Inventory - &Vendor Purchases';
                Image = "Report";
                RunObject = Report 714;
            }
            action("Inventory &Cost and Price List")
            {
                Caption = 'Inventory &Cost and Price List';
                Image = "Report";
                RunObject = Report 716;
            }
            action("Stock Re-Order Levels")
            {
                Caption = 'Stock Re-Order Levels';
                Image = "Report";
              //todo  RunObject = Report 51523249;
            }
        }
        area(embedding)
        {
            action(PurchaseOrders)
            {
                Caption = 'Purchase Orders';
            //todo   RunObject = Page "Purchase Order List";
            }
            action(PurchaseOrdersPendConf)
            {
                Caption = 'Pending Confirmation';
               //todo RunObject = Page "Purchase Order List";
              //todo  RunPageView = WHERE(Status=FILTER(Open));
            }
            action(PurchaseOrdersPartDeliv)
            {
                Caption = 'Partially Delivered';
                //todoRunObject = Page "Purchase Order List";
                //todo RunPageView = WHERE(Status=FILTER(Released),
                //                     Receive=FILTER(true),
                //                     Completely Received=FILTER(No));
            }
            action("Purchase Quotes")
            {
                Caption = 'Purchase Quotes';
             //todo   RunObject = Page "Purchase Quotes";
            }
            action("Blanket Purchase Orders")
            {
                Caption = 'Blanket Purchase Orders';
                RunObject = Page 9310;
            }
            action("Purchase Credit Note")
            {
                RunObject = Page "Purchase Credit Memos";
            }
            action("Sales Invoices")
            {
                RunObject = Page "Sales Invoice List";
            }
            action("Purchase Invoices")
            {
                Caption = 'Purchase Invoices';
                RunObject = Page "Purchase Invoices";
            }
            action("Purchase Return Orders")
            {
                Caption = 'Purchase Return Orders';
                RunObject = Page 9311;
            }
            action("Purchase Credit Memos")
            {
                Caption = 'Purchase Credit Memos';
                RunObject = Page "Purchase Credit Memos";
            }
            action(Itemss)
            {
                Caption = 'Items';
                Image = Item;
              RunObject = Page "Item List";
            }
            action("Nonstock&Items")
            {
                Caption = 'Nonstock Items';
                Image = NonStockItem;
                //todo RunObject = Page "Catalog Item List";
            }
            action("Stockkeeping&Units")
            {
                Caption = 'Stockkeeping Units';
                Image = SKU;
              //todo  RunObject = Page "Stockkeeping Unit List";
            }
            action("Purchase Analysis Reports")
            {
                Caption = 'Purchase Analysis Reports';
                RunObject = Page 9375;
                RunPageView = WHERE("Analysis Area"=FILTER(Purchase));
            }
            action("Inventory&Analysis Reports")
            {
                Caption = 'Inventory Analysis Reports';
                RunObject = Page "Analysis Report Inventory";
                RunPageView = WHERE("Analysis Area"=FILTER(Inventory));
            }
            action("Item&Journals")
            {
                Caption = 'Item Journals';
                //Todo RunObject = Page "Item Journal Batches";
                // RunPageView = WHERE("Template Type"=CONST(Item),
                //                     Recurring=CONST(No));
            }
            action("Purchase Journals")
            {
                Caption = 'Purchase Journals';
                RunObject = Page "General Journal Batches";
                //todo RunPageView = WHERE("Template Type"=CONST(Purchases),
                //                     Recurring=CONST(No));
            }
        }
        area(sections)
        {
            group(Stores)
            {
                Caption = 'Stores';
                Image = Sales;
                action(Items)
                {
                    Caption = 'Items';
                    Image = Item;
                   //todo RunObject = Page "Item List";
                }
                action("Item Journals")
                {
                    Caption = 'Item Journals';
                    //todo RunObject = Page "Item Journal Batches";
                    // RunPageView = WHERE("Template Type"=CONST(Item),
                    //                     Recurring=CONST(No));
                }
                action("Store Requistions")
                {
                    Caption = 'Store Requistions';
                    RunObject = Page "Store Requisitions List";
                }
                action("Approved Stores Requistions")
                {
                    RunObject = Page "Approved Store Requisitions";
                }
                action("Posted Stores Requistions")
                {
                    RunObject = Page "Posted Store Requisitions";
                }
                action("Nonstock Items")
                {
                    Caption = 'Nonstock Items';
                    Image = NonStockItem;
                    RunObject = Page "Catalog Item List";
                }
                action("Stockkeeping Units")
                {
                    Caption = 'Stockkeeping Units';
                    Image = SKU;
                    RunObject = Page "Stockkeeping Unit List";
                }
                action("Inventory Analysis Reports")
                {
                    Caption = 'Inventory Analysis Reports';
                    RunObject = Page "Analysis Report Inventory";
                    RunPageView = WHERE("Analysis Area"=FILTER(Inventory));
                }
            }
            group(Procurement)
            {
                Caption = 'Procurement';
                Image = Sales;
                action(Itemsss)
                {
                    Caption = 'Items';
                    Image = Item;
                  RunObject = Page "Item List";
                }
                action("Item&Journalss")
                {
                    Caption = 'Item Journals';
                    //todo RunObject = Page "Item Journal Batches";
                    // RunPageView = WHERE("Template Type"=CONST(Item),
                    //                     Recurring=CONST(No));
                }
                action(" Fixed Asset List-Responsible Employee")
                {
                    Caption = ' Fixed Asset List-Responsible Employee';
                    RunObject = Page 51523624;
                }
                action("Fixed Asset")
                {
                    Caption = 'Fixed Asset List Incomplete';
                    RunObject = Page 51523622;
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Image = Vendor;
                 //todo   RunObject = Page "Vendor List";
                }
                action("Purchase&Quotes")
                {
                    caption = 'Purchase Quotes';
                   //todo RunObject = Page "Purchase Quotes";
                }
                action("Purchase Orders Approved")
                {
                    RunObject = Page 51523526;
                }
            }
            group("Self Service")
            {
                Caption = 'Self Service';
                Image = Sales;
                action("Stores Requisitions")
                {
                    Caption = 'Stores Requisitions';
                    RunObject = Page "Store Requisitions List- self";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase requisition list-self";
                    Visible = true;
                }
                action("Imprest Requisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprests List-Open";
                }
                action("Imprest Requisitions Pending")
                {
                    RunObject = Page "Imprests List-Pending";
                }
                action("Imprest Requisitions Approved")
                {
                    RunObject = Page "Imprests List-Approved";
                }
                action("Imprest Surrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "Leave Application List-Open";
                }
            }
            group("RFQ and Approved RFQs")
            {
                Caption = 'RFQ and Approved RFQs';
                action("Purchase Requisitions")
                {
                    Caption = 'Purchase Requisitions';
                    RunObject = Page "Purchase requisition list";
                }
                action("Approved Purchase Requisitions")
                {
                    RunObject = Page "Approved Purchase requisitions";
                }
                action("Approved Purchase Assigned")
                {
                    RunObject = Page 51523583;
                }
                action("RFQs Created")
                {
                    Caption = 'RFQs Created';
                    RunObject = Page 51523604;
                }
                action("Rejected Approved PR")
                {
                    Caption = 'Rejected Approved PR';
                    RunObject = Page 51523605;
                }
                action("PRs Pending Committe Approval")
                {
                    Caption = 'PRs Pending Committe Approval';
                    RunObject = Page 51523590;
                }
                action("PRs Committe Approved")
                {
                    Caption = 'PRs Committe Approved';
                    RunObject = Page 51523591;
                }
                action("LPO Created Purchase req")
                {
                    RunObject = Page 51523567;
                }
                action("Request For Quotation")
                {
                    RunObject = Page 51523367;
                }
                action("RFQ Pending Approval")
                {
                    RunObject = Page 51523568;
                }
                action("RFQ Approved")
                {
                    RunObject = Page 51523569;
                }
                action("Purchase Orders")
                {
                   //TODO RunObject = Page "Purchase Order List";
                }
            }
            group("Employee Requisition")
            {
                Caption = 'Employee Requisition';
                action("Employee Requisitions")
                {
                    RunObject = Page "Employee Requisitions";
                }
                action("Employee Requisitions Pending")
                {
                    RunObject = Page "Employee Requisitions Pending";
                }
                action("Employee Requisitions Approved")
                {
                    RunObject = Page "Employee Requisitions Approved";
                }
            }
            group(Fleet)
            {
                action("Fleet Booking (New)")
                {
                    RunObject = Page "Fleet Booking List";
                }
                action("Fleet Booking Pending")
                {
                    RunObject = Page "Fleet Booking Pending";
                }
                action("Fleet Booking Approved")
                {
                    RunObject = Page "Fleet Booking Approved";
                }
            }
            group(Leave)
            {
                action("New Leave Application")
                {
                    RunObject = Page "Leave Application List-Open";
                }
                action("Leave Pending Approval")
                {
                    RunObject = Page "Leave Application List-Pending";
                }
                action("Approved Leave")
                {
                    RunObject = Page 51523539;
                }
            }
            group(SpaceBooking)
            {
                Caption = 'Space Booking';
                action("Space Bookings-New")
                {
                    RunObject = Page 51523701;
                }
                action("Space Bookings-Pending")
                {
                    RunObject = Page 51523702;
                }
                action("Space Bookings-Approved")
                {
                    RunObject = Page 51523703;
                }
                action("Space Bookings-Rejected")
                {
                    RunObject = Page 51523704;
                }
            }
            group("Memo Requistion")
            {
                Caption = 'Memo Requistion';
                Visible = true;
                action("Memo Requisition New")
                {
                    Caption = 'Memo Requisition New';
                    RunObject = Page "Memo List";
                }
                action("Memo Req pending Approval")
                {
                    Caption = 'Memo Req pending Approval';
                    RunObject = Page "Memo Pending Approval List";
                }
                action("Memo Requistion Approved")
                {
                    Caption = 'Memo Requistion Approved';
                    RunObject = Page "Memo Approved List";
                }
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation Pending Approval")
                {
                    RunObject = Page 51523530;
                }
                action("Facilitation Approved")
                {
                    RunObject = Page 51523531;
                }
                action("Facilitation New")
                {
                    RunObject = Page 51523528;
                }
            }
            group(ProcurementPlans)
            {
                Caption = 'Procurement Plans';
                Image = ResourcePlanning;
                action("Procurement Plans-New")
                {
                    Caption = 'Procurement Plans-New';
                  //TODO  RunObject = Page 51523712;
                }
                action("Procurement Plans-Pending")
                {
                    Caption = 'Procurement Plans-Pending';
                  //TODO  RunObject = Page 51523713;
                }
                action("Procurement Plans-Approved")
                {
                    Caption = 'Procurement Plans-Approved';
                   //TODO RunObject = Page 51523714;
                }
                action("Procurement Plans-Rejected")
                {
                    Caption = 'Procurement Plans-Rejected';
                //TODO   RunObject = Page 51523715;
                }
            }
            group(ConsolidatedProcurementPlans)
            {
                Caption = 'Consolidated Procurement Plans';
                Image = ResourcePlanning;
                action("Consolidated Procurement Plans-New")
                {
                    Caption = 'Consolidated Procurement Plans-New';
                 //TODO   RunObject = Page 51523719;
                }
                action("Consolidated Procurement Plans-Pending")
                {
                    Caption = 'Consolidated Procurement Plans-Pending';
                //TODO    RunObject = Page 51523720;
                }
                action("Consolidated Procurement Plans-Approved")
                {
                    Caption = 'Consolidated Procurement Plans-Approved';
                  //TODO  RunObject = Page 51523721;
                }
                action("Consolidated Procurement Plans-Rejected")
                {
                    Caption = 'Consolidated Procurement Plans-Rejected';
                //TODO    RunObject = Page 51523722;
                }
            }
            group(ContractInitiation)
            {
                Caption = 'Contract Initiation';
                Image = ResourcePlanning;
                action("Contract Initiation-New")
                {
                    Caption = 'Contract Initiation-New';
                 //TODO   RunObject = Page 51523727;
                }
                action("Contract Initiation-Pending")
                {
                    Caption = 'Contract Initiation-Pending';
                    RunObject = Page 51523728;
                }
                action("Contract Initiation-Approved")
                {
                    Caption = 'Contract Initiation-Approved';
                    RunObject = Page 51523729;
                }
                action("Contract Initiation-Rejected")
                {
                    Caption = 'Contract Initiation-Rejected';
                    RunObject = Page 51523730;
                }
            }
            group(ContractDraft)
            {
                Caption = 'Contract Draft';
                Image = ResourcePlanning;
                action("Contract Draft-New")
                {
                    Caption = 'Contract Draft-New';
                    RunObject = Page 51523751;
                }
                action("Contract Draft-Pending")
                {
                    Caption = 'Contract Draft-Pending';
                    RunObject = Page 51523752;
                }
                action("Contract Draft-Approved")
                {
                    Caption = 'Contract Draft-Approved';
                    RunObject = Page 51523753;
                }
                action("Contract Draft-Rejected")
                {
                    Caption = 'Contract Draft-Rejected';
                    RunObject = Page 51523754;
                }
            }
            group(ContractApproval)
            {
                Caption = 'Contract Approval';
                Image = ResourcePlanning;
                action("Contract Approval-New")
                {
                    Caption = 'Contract Approval-New';
                  //TODO  RunObject = Page 51523734;
                }
                action("Contract Approval-Pending")
                {
                    Caption = 'Contract Approval-Pending';
                 //TODO   RunObject = Page 51523735;
                }
                action("Contract Approval-Approved")
                {
                    Caption = 'Contract Approval-Approved';
                 //TODO   RunObject = Page 51523736;
                }
                action("Contract Approval-Rejected")
                {
                    Caption = 'Contract Approval-Rejected';
                  //TODO  RunObject = Page 51523737;
                }
            }
            group(Setup)
            {
                Caption = 'Setups';
                Image = Setup;
                action("Procurement Plan Periods")
                {
                    Caption = 'Procurement Plan Periods';
                  //TODO  RunObject = Page 51523716;
                }
                action("Procurement Plan Categories")
                {
                    Caption = 'Procurement Plan Categories';
                    RunObject = Page 51523711;
                }
                action("Procurement Plan Budgets")
                {
                    Caption = 'Procurement Plan Budgets';
                    RunObject = Page 51523724;
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                  //TODO  RunObject = Page "Requests to Approve";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                  //TODO  RunObject = Page "Approval Request Entries";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                  //TODO  RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                 //TODO   RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                 //TODO   RunObject = Page "Posted Return Shipments";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                //TODO    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Posted Store Requisitions")
                {
                    Caption = 'Posted Store Requisitions';
                    RunObject = Page "Posted Store Requisitions";
                }
                action("Posted Internal Requisitions")
                {
                    Caption = 'Posted Internal Requisitions';
                    RunObject = Page 51523149;
                    Visible = false;
                }
                action("Posted Imprest Requisition")
                {
                    Caption = 'Posted Imprest Requisition';
                    RunObject = Page 51523141;
                }
                action("Posted Imprest Surrender")
                {
                    Caption = 'Posted Imprest Surrender';
                    RunObject = Page 51523143;
                }
            }
        }
        area(creation)
        {
            action("Fixed Asset Creation Card")
            {
                Caption = 'Fixed Asset Creation Card';
                Image = FixedAssets;
                Promoted = true;
                RunObject = Page 51523621;
            }
            action("Purchase &Quote")
            {
                Caption = 'Purchase &Quote';
                Image = Quote;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
               //TODO RunObject = Page "Purchase Quote";
                RunPageMode = Create;
            }
            action("Purchase &Invoice")
            {
                Caption = 'Purchase &Invoice';
                Image = NewPurchaseInvoice;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              //TODO  RunObject = Page "Purchase Invoice";
                RunPageMode = Create;
            }
            action("Purchase &Order")
            {
                Caption = 'Purchase &Order';
                Image = Document;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              //TODO  RunObject = Page "Purchase Order";
                RunPageMode = Create;
            }
            action("Purchase &Return Order")
            {
                Caption = 'Purchase &Return Order';
                Image = ReturnOrder;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
               //TODO RunObject = Page "Purchase Return Order";
                RunPageMode = Create;
            }
        }
        area(processing)
        {
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("&Purchase Journal")
            {
                Caption = '&Purchase Journal';
                Image = Journals;
               //TODO RunObject = Page "Purchase Journal";
            }
            action("Item &Journal")
            {
                Caption = 'Item &Journal';
                Image = Journals;
             //TODO   RunObject = Page "Item Journal";
            }
            action("Order Plan&ning")
            {
                Caption = 'Order Plan&ning';
                Image = Planning;
            //TODO    RunObject = Page "Order Planning";
            }
            // separator()
            // {
            // }
            action("Requisition &Worksheet")
            {
                Caption = 'Requisition &Worksheet';
                Image = Worksheet;
                //TODO RunObject = Page "Req. Wksh. Names";
                // RunPageView = WHERE("Template Type"=CONST(Req.),
                //                     Recurring=CONST(No));
            }
            action("Pur&chase Prices")
            {
                Caption = 'Pur&chase Prices';
                Image = Price;
               //TODO RunObject = Page "Purchase Prices";
            }
            action("Purchase &Line Discounts")
            {
                Caption = 'Purchase &Line Discounts';
                Image = LineDiscount;
               //TODO RunObject = Page "Purchase Line Discounts";
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action("Navi&gate")
            {
                Caption = 'Navi&gate';
                Image = Navigate;
               //TODO RunObject = Page Navigate;
            }
        }
    }
}

profile "Procurement"
{
    Description = 'Procurement Role Center';
    RoleCenter = "CBSL Procurement Role Center";
    Caption = 'Procurement Role Center';
}
