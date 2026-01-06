

page 51523559 "CBSL HRrolecentre"
{
    PageType = RoleCenter;
    ApplicationArea = all;
    UsageCategory = Administration;

    layout
    {
        area(rolecenter)
        {
            group(" ")
            {
                part("Purchase Agent Activities"; "Purchase Agent Activities")
                {
                    Visible = false;
                }
            }
            group("  ")
            {
                Visible = false;
                systempart(MyNotes; MyNotes)
                {
                }
                // part(; 771)
                // {
                // }
                part("Purchase Performance"; "Purchase Performance")
                {
                    Visible = false;
                }
                // part(; 772)
                // {
                // }
                part("Inventory Performance"; "Inventory Performance")
                {
                    Visible = false;
                }
                part("Report Inbox Part"; "Report Inbox Part")
                {
                }
                part("My Job Queue"; "My Job Queue")
                {
                    Visible = false;
                }
                part("My Items"; "My Items")
                {
                }
                part("Copy Profile"; "Copy Profile")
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
        }
        area(embedding)
        {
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
                 //todo   RunObject = Page "Item Journal Batches";
                  //todo  RunPageView = WHERE("Template Type" = CONST(Item), Recurring = CONST(false));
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
                    RunPageView = WHERE("Analysis Area" = FILTER(Inventory));
                }
            }
            group(Procurement)
            {
                Caption = 'Procurement';
                Enabled = false;
                Image = Sales;
                Visible = false;
                action(Item)
                {
                    Caption = 'Items';
                    Image = Item;
                  RunObject = Page "Item List";
                }
                action("Item Journal")
                {
                    Caption = 'Item Journals';
                  RunObject = Page "Item Journal Batches"; 
                   //todo RunPageView = WHERE("Template Type" = CONST(Item),
                        //                Recurring = CONST(false));
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Image = Vendor;
                   //todo RunObject = Page "Vendor List";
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
                  //todo  RunObject = Page "Purchase Quotes";
                }
                action("Purchase Orders")
                {
                  //todo  RunObject = Page "Purchase Order List";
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
                action("Approved Purchase Requistions")
                {
                    RunObject = Page "Petty Cash-Open";
                }
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    RunObject = Page "Leave Application List-Open";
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
                    RunObject = Page "Leave Application List-Approvd";
                }
                action("All Leaves Open")
                {
                    RunObject = Page "Leave Application List-OpenHR";
                }
                action("All Leave Pending")
                {
                    RunObject = Page "Leave Application PendingHR";
                }
                action("All leave Approved")
                {
                    RunObject = Page "Leave Application ApprovdHR";
                }
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation Pending Approval")
                {
                    RunObject = Page "Petty Cash-Pending";
                }
                action("Facilitation Approved")
                {
                    RunObject = Page "Petty Cash-Approved";
                }
                action("Facilitation New")
                {
                    RunObject = Page "Petty Cash-Open";
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = Alerts;
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                  //todo  RunObject = Page "Requests to Approve";
                }
                action("Student Clearance (Open)")
                {
                    RunObject = Page "ACA-Student Clearance (Open)";
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page "ACA-Student Clearance(Cleared)";
                }
                action("Request To Clear")
                {
                    RunObject = Page "Request To Clear";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                  //todo  RunObject = Page "Approval Request Entries";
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
                  //todo  RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                  //todo  RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                 //todo   RunObject = Page "Posted Return Shipments";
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
                    RunObject = Page "Internal Requisition List-Post";
                    Visible = false;
                }
                action("Posted Imprest Requisition")
                {
                    Caption = 'Posted Imprest Requisition';
                    RunObject = Page "Posted imprest list";
                }
                action("Posted Imprest Surrender")
                {
                    Caption = 'Posted Imprest Surrender';
                    RunObject = Page "Posted Travel Advs. Accounting";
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
               //todo RunObject = Page "Purchase Quote";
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
             //todo  RunObject = Page "Item Journal";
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
                // RunPageView = WHERE("Template Type" = CONST("Req."),
                //      Recurring = CONST(false));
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
               //todo RunObject = Page "Purchase Line Discounts";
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
               //todo RunObject = Page Navigate;
                Visible = false;
            }
        }
    }
}

profile "HR Role Centre"
{
    Description = 'HR Role Center';
    RoleCenter = "CBSL HRrolecentre";
    Caption = 'HR Role Center';
}