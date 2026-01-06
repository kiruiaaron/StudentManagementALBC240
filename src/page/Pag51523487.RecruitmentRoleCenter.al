page 51523487 "Recruitment Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                part("Purchase Agent Activities";"Purchase Agent Activities")
                {
                    Visible = false;
                }
            }
            group("  ")
            {
                Visible = false;
                systempart("My Notes";MyNotes)
                {
                }
                part("Purchase Performance";"Purchase Performance")
                {
                }
                // part("Purchase Performance";"Purchase Performance")
                // {
                //     Visible = false;
                // }
                part("Inventory Performance";"Inventory Performance")
                {
                }
                // part("Inventory Performance";"Inventory Performance")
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
            action("Space booking Report")
            {
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Report "Space Booking Schedule";
            }
        }
        area(embedding)
        {
            action("Store Requisition - Approved")
            {
                RunObject = Page "Approved Store Requisitions";
            }
        }
        area(sections)
        {
            group(Stores)
            {
                Caption = 'Stores';
                Enabled = false;
                Image = Sales;
                Visible = false;
                action(Items)
                {
                    Caption = 'Items';
                    Image = Item;
                   RunObject = Page "Item List";
                }
                action("Item Journals")
                {
                    Caption = 'Item Journals';
                  RunObject = Page "Item Journal Batches"; 
                 //todo   RunPageView = WHERE("Template Type"=CONST(Item),
                                     //   Recurring=CONST(No));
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
                Enabled = false;
                Image = Sales;
                Visible = false;
                action(Itemss)
                {
                    Caption = 'Items';
                    Image = Item;
                  RunObject = Page "Item List";
                }
                action("Item&Journals")
                {
                    Caption = 'Item Journals';
                  //tpdp  RunObject = Page "Item Journal Batches";
                  //todo  RunPageView = WHERE("Template Type"=CONST(Item),
                     //                   Recurring=CONST(No));
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Image = Vendor;
                    //todoRunObject = Page "Vendor List";
                }
                action("Purchase Requisitions")
                {
                    Caption = 'Purchase Requisitions';
                    RunObject = Page "Purchase requisition list";
                }
                action("Approved Purchase Requisitions")
                {
                    RunObject = Page "Approved Purchase requisitions";
                }
                action("Request For Quotation")
                {
                    RunObject = Page "Employee Appraisal";
                }
                action("Purchase Quotes")
                {
                   RunObject = Page "Purchase Quotes";
                }
                action("Purchase Orders")
                {
                   RunObject = Page "Purchase Order List";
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
                action("Approved Store Requisitions")
                {
                    RunObject = Page "Approved Store Requisitions";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase requisition list-self";
                    Visible = true;
                }
                action("Approved Purchase Requisition")
                {
                    RunObject = Page "Approved Purchase req Self";
                }
                action("Imprest Requisitions")
                {
                    Caption = 'Imprest Requisitions';
                    RunObject = Page "Imprests List-Open";
                }
                action("Imprest Pending Approval")
                {
                    RunObject = Page "Imprests List-Pending";
                }
                action("Imprest Approved")
                {
                    RunObject = Page "Imprests List-Approved";
                }
                action("Imprest Surrender")
                {
                    Caption = 'Imprest Surrender';
                    RunObject = Page "Imprest Accounting";
                }
                action("Imprest Surrender Pending")
                {
                    RunObject = Page "Imprest Accounting-Pending App";
                }
                action("Imprest Surrender Approved")
                {
                    RunObject = Page "Imprest Accounting-Approved";
                }
                action("Student List")
                {
                    RunObject = Page "Admitted Students";
                }
                action("Fleet Booking")
                {
                    RunObject = Page "Fleet Booking List";
                }
                action("Fleet Booking Pending")
                {
                    RunObject = Page "Fleet Booking Pending";
                }
                action("Approved Fleet Booking")
                {
                    RunObject = Page "Fleet Booking Approved";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    Enabled = false;
                    RunObject = Page "Leave Application List-Open";
                    Visible = false;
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
            group(Leave)
            {
                Enabled = false;
                Visible = false;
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
            group("Space Booking")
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
            group(Recruitment)
            {
                Caption = 'Recruitment';
                action("Candidates Shortlist")
                {
                    Caption = 'Candidates Shortlist';
                    RunObject = Page 51523480;
                }
                action("Interview Invitations")
                {
                    Caption = 'Interview Invitations';
                    RunObject = Page 51523483;
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                 //todo   RunObject = Page "Requests to Approve";
                }
                action("Clearance Requests to Approve")
                {
                    Caption = 'Clearance Requests to Approve';
                    RunObject = Page 51523669;
                }
                action("Student Clearance (Open)")
                {
                    RunObject = Page 51523421;
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page 51523423;
                }
                action("Request To Clear")
                {
                    RunObject = Page 51523429;
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                   //todo RunObject = Page "Approval Request Entries";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Enabled = false;
                Image = FiledPosted;
                Visible = false;
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                 //todo   RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                //todo    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                  //todo  RunObject = Page "Posted Return Shipments";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                  //todo  RunObject = Page "Posted Purchase Credit Memos";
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
            action("Purchase &Quote")
            {
                Caption = 'Purchase &Quote';
                Image = Quote;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              ///todo  RunObject = Page "Purchase Quote";
                RunPageMode = Create;
                Visible = false;
            }
            action("Purchase &Invoice")
            {
                Caption = 'Purchase &Invoice';
                Image = NewPurchaseInvoice;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              //todo  RunObject = Page "Purchase Invoice";
                RunPageMode = Create;
                Visible = false;
            }
            action("Purchase &Order")
            {
                Caption = 'Purchase &Order';
                Image = Document;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              //todo  RunObject = Page "Purchase Order";
                RunPageMode = Create;
                Visible = false;
            }
            action("Purchase &Return Order")
            {
                Caption = 'Purchase &Return Order';
                Image = ReturnOrder;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
              RunObject = Page "Purchase Return Order";
                RunPageMode = Create;
                Visible = false;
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
              //todo  RunObject = Page "Purchase Journal";
                Visible = false;
            }
            action("Item &Journal")
            {
                Caption = 'Item &Journal';
                Image = Journals;
               //todo RunObject = Page "Item Journal";
                Visible = false;
            }
            action("Order Plan&ning")
            {
                Caption = 'Order Plan&ning';
                Image = Planning;
              //todo  RunObject = Page "Order Planning";
                Visible = false;
            }
            // separator()
            // {
            // }
            action("Requisition &Worksheet")
            {
                Caption = 'Requisition &Worksheet';
                Image = Worksheet;
               //todo RunObject = Page "Req. Wksh. Names";
                // RunPageView = WHERE("Template Type"=CONST("Req."),
                //                     Recurring=CONST(No));
                Visible = false;
            }
            action("Pur&chase Prices")
            {
                Caption = 'Pur&chase Prices';
                Image = Price;
             //todo  RunObject = Page "Purchase Prices";
                Visible = false;
            }
            action("Purchase &Line Discounts")
            {
                Caption = 'Purchase &Line Discounts';
                Image = LineDiscount;
              //todo  RunObject = Page "Purchase Line Discounts";
                Visible = false;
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
              //todo  RunObject = Page Navigate;
                Visible = false;
            }
        }
    }
}

