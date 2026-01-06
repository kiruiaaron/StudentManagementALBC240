

page 51523570 "CBSL IR Role Centre"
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
                part("Purchase Agent Activities"; 9063)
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
            group("Admissions Reports")
            {
                Caption = 'Academics Reports';
                Image = Departments;
                action("Nominal Roll")
                {
                    Image = DataEntry;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Enrollement Details";
                }
                action("Admission Register")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Applicants Data";
                }
                action("Admission Update")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Admission Update";
                }
                action("Registration Summary")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Reg Summary Enrollment";
                }
                action("Course Registration Report1")
                {
                    RunObject = Report "Course Registration Report";
                }
                action("Disability Information")
                {
                    RunObject = Report "Disability Information";
                }
                action("Students Admission Contacts")
                {
                    Image = "Report";
                    RunObject = Report "Students Admision Contacts";
                }
            }
            group("Registration Reports")
            {
                Caption = 'Registration Reports';
                Image = RegisteredDocs;
                action("Registration Summary By Category")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Summary - Programme Category";
                }
                action("Summary - Prog_Stage Category")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Summary - Prog_Stage Category";
                }
                action("Registration Summary By Programme")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Summary Enrol Prog_By Filters";
                }
                action("By Programme")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Summary Enrollment - Programme";
                }
                action("By Stage")
                {
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Summary Enrollment - Programme";
                }
                action("SSS/Regular Admissions")
                {
                    Image = "report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = false;
                    PromotedOnly = false;
                    RunObject = Report "Admission Update";
                }
                action("Class List Paid & Allowed")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List- Paid & Paid";
                }
                action("Class List  Not Paid & Allowed")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List  Not Paid & Allowed";
                }
                action("Class List- Paid & Paid SPP")
                {
                    Caption = 'Class List- Paid & Allowed & Paid SPP';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List- Paid & Paid-SPP";
                }
                action("Class List- Paid & Allowed")
                {
                    Caption = 'Class List- Paid & Allowed & Paid SPP';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List- Paid & Paid";
                }
                action("Class List- Paid & Paid-NEW")
                {
                    Caption = 'Class List- Paid & Allowed & Paid SPP';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List- Paid & Paid S";
                }
                action("Class List")
                {
                    Caption = 'Class List';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Class List";
                }
                action("Class List Wthout Fee Payment")
                {
                    RunObject = Report "Class List";
                }
                action("Student List2")
                {
                    Image = ResourceJournal;
                    Promoted = true;
                    PromotedCategory = "Report";
                    //todo RunObject = Report "Trial Balance"7000;
                }
                action("Other Charges Report")
                {
                    Image = ChangeBatch;
                    Promoted = true;
                    PromotedCategory = "Report";
                    //todo RunObject = Report "Trial Balance"6120;
                }
                action("Students Registered")
                {
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Students Registered";
                }
                action("Student Exemptions")
                {
                    Image = Excise;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Students Exemptions";
                }
                action("Student Details")
                {
                    Caption = 'Student Details';
                    Image = CustomerLedger;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Students Details2";
                }
                action("Student Contacts")
                {
                    Caption = 'Student Contacts';
                    Image = ContactReference;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Students Contacts";
                }
                action("Course Registration_Stream")
                {
                    Image = RegisteredDocs;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Course Registration_Stream";
                }
                action("Course Registration Form")
                {
                    Caption = 'Course Registration Form';
                    Image = ResourceCosts;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Course Registration Form";
                }
            }
            group("Examination Reports")
            {
                Caption = 'Examination Reports';
                Image = SNInfo;
                action("Nominal Roll Exams")
                {
                    Image = DataEntry;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Enrollement Details";
                }
                action(" Exam Audit")
                {
                    Caption = ' Exam Audit';
                    Image = AnalysisView;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report "Exam Marks2 Portal";
                    Visible = false;
                }
                action("Graduation contacts")
                {
                    Image = calls;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;
                    RunObject = Report "Graduation List - Contacts";
                }
                action("Admission Report")
                {
                    Image = Registered;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Admissions Report";
                }
                action("Course Registration Report Aud")
                {
                    Image = Registered;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Course Registration Report Aud";
                }
                action("Examination Audit")
                {
                    Image = EditAdjustments;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Examination Audit2";
                }
                action("Course Reg_Paid")
                {
                    Image = PaymentPeriod;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Course Reg_Balances";
                }
            }


            group("General Academics")
            {
                action("Student List")
                {
                    RunObject = Page "Admitted Students";
                }
                action(Registration2)
                {
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List";
                }
                action("Students Card2")
                {
                    Image = Registered;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student List";
                }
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
                    ////todo RunObject = Page "Item Journal Batches";
                    // RunPageView = WHERE("Template Type" = CONST(Item),
                    //                     Recurring = CONST(false));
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
                    RunPageView = WHERE("Template Type" = CONST(Item),
                                        Recurring = CONST(false));
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Image = Vendor;
                    RunObject = Page "Vendor List";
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
                    RunObject = Page "Leave Application List-Approvd";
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
                   //todo RunObject = Page "Requests to Approve";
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
            group("Student Finance")
            {
                Caption = 'Student Finance';
                Image = CostAccounting;
                action("Student Information")
                {
                    Caption = 'Student Information';
                    RunObject = Page "Student List";
                }
                action(Registration)
                {
                    Caption = 'Student Billing';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List";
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
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Posted Return Shipments")
                {
                    Caption = 'Posted Return Shipments';
                    RunObject = Page "Posted Return Shipments";
                }
                action("Posted Purchase Credit Memos")
                {
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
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
                RunObject = Page "Purchase Quote";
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
                //todoRunObject = Page "Purchase Return Order";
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
             //todo   RunObject = Page "Purchase Journal";
                Visible = false;
            }
            action("Item &Journal")
            {
                Caption = 'Item &Journal';
                Image = Journals;
            //todo    RunObject = Page "Item Journal";
                Visible = false;
            }
            action("Order Plan&ning")
            {
                Caption = 'Order Plan&ning';
                Image = Planning;
                RunObject = Page "Order Planning";
                Visible = false;
            }
            // separator()
            // {
            // }
            action("Requisition &Worksheet")
            {
                Caption = 'Requisition &Worksheet';
                Image = Worksheet;
                RunObject = Page "Req. Wksh. Names";
                RunPageView = WHERE("Template Type" = CONST("Req."),
                                    Recurring = CONST(false));
                Visible = false;
            }
            action("Pur&chase Prices")
            {
                Caption = 'Pur&chase Prices';
                Image = Price;
                RunObject = Page "Purchase Prices";
                Visible = false;
            }
            action("Purchase &Line Discounts")
            {
                Caption = 'Purchase &Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts";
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
             //todo   RunObject = Page Navigate;
                Visible = false;
            }
        }
    }
}

profile "IR Role Centre"
{
    Description = 'IR Role Center';
    RoleCenter = "CBSL IR Role Centre";
    Caption = 'IR Role Center';
}

