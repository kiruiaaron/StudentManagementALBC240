page 51523253 "CBSL Academic Role Center"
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
                part("Students Cue";"Students Cue")
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Students Cue';
                }
                part("Applications Cue";51523255)
                {
                    ApplicationArea = Basic,Suite;
                }
                systempart(Outlook;Outlook)
                {
                }
            }
            group("  ")
            {
                systempart(MyNotes;MyNotes)
                {
                    Visible = true;
                }
                part("Admitted Students-RC";"Admitted Students-RC")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Academics)
            {
                Caption = 'Academics';
                Image = Departments;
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
                        RunObject = Report 51523006;
                    }
                    action("Admission Register")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523088;
                    }
                    action("Admission Update")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523141;
                    }
                    action("Registration Summary")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523026;
                    }
                    action("Course Registration Report1")
                    {
                        RunObject = Report 51523153;
                    }
                    action("Disability Information")
                    {
                        RunObject = Report 51523181;
                    }
                    action("Students Admission Contacts")
                    {
                        Image = "Report";
                        RunObject = Report 51523162;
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
                        RunObject = Report 51523142;
                    }
                    action("Summary - Prog_Stage Category")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523145;
                    }
                    action("Registration Summary By Programme")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523155;
                    }
                    action("By Programme")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523007;
                    }
                    action("By Stage")
                    {
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523007;
                    }
                    action("SSS/Regular Admissions")
                    {
                        Image = "report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = false;
                        PromotedOnly = false;
                        RunObject = Report 51523141;
                    }
                    action("Class List Paid & Allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523009;
                    }
                    action("Class List  Not Paid & Allowed")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523010;
                    }
                    action("Class List- Paid & Paid SPP")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523011;
                    }
                    action("Class List- Paid & Allowed")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523009;
                    }
                    action("Class List- Paid & Paid-NEW")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523012;
                    }
                    action("Class List")
                    {
                        Caption = 'Class List';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523179;
                    }
                    action("Class List Wthout Fee Payment")
                    {
                        RunObject = Report 51523179;
                    }
                    action("Student List")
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
                     //todo   RunObject = Report "Trial Balance"6120;
                    }
                    action("Students Registered")
                    {
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523013;
                    }
                    action("Student Exemptions")
                    {
                        Image = Excise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523014;
                    }
                    action("Student Details")
                    {
                        Caption = 'Student Details';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523015;
                    }
                    action("Student Contacts")
                    {
                        Caption = 'Student Contacts';
                        Image = ContactReference;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523016;
                    }
                    action("Course Registration_Stream")
                    {
                        Image = RegisteredDocs;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523154;
                    }
                    action("Course Registration Form")
                    {
                        Caption = 'Course Registration Form';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523017;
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
                        RunObject = Report 51523006;
                    }
                    action(" Exam Audit")
                    {
                        Caption = ' Exam Audit';
                        Image = AnalysisView;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523139;
                        Visible = false;
                    }
                    action("Graduation contacts")
                    {
                        Image = calls;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedIsBig = true;
                        RunObject = Report 51523056;
                    }
                    action("Admission Report")
                    {
                        Image = Registered;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report 51523143;
                    }
                    action("Course Registration Report Aud")
                    {
                        Image = Registered;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report 51523147;
                    }
                    action("Examination Audit")
                    {
                        Image = EditAdjustments;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Report 51523061;
                    }
                }
                action("Course Reg_Paid")
                {
                    Image = PaymentPeriod;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report 51523148;
                }
            }
            group("Periodic Activities")
            {
                group(PerAc)
                {
                    Caption = 'Periodic Activities';
                    Image = Transactions;
                    action("Graduation Charges (Unposted)")
                    {
                        Caption = 'Graduation Charges (Unposted)';
                        Image = UnApply;
                        Promoted = true;
                        PromotedIsBig = true;
                        RunObject = Page 51523257;
                    }
                    action("Lecturer units")
                    {
                        Image = TilePeople;
                        Promoted = false;
                        RunObject = Page 51523069;
                    }
                    action("Units Merging")
                    {
                        Caption = 'Units Merging';
                        Image = MapAccounts;
                        Promoted = true;
                        PromotedCategory = Category4;
                        PromotedIsBig = true;
                        PromotedOnly = true;
                        RunObject = Page 51523773;
                    }
                }
            }
        }
        area(embedding)
        {
            action("Stores Requisitions")
            {
                Caption = 'Stores Requisitions';
                RunObject = Page "Store Requisitions List";
            }
            action("Purchase Requisition")
            {
                Caption = 'Purchase Requisition';
                RunObject = Page "Purchase requisition list";
            }
            action("Approved Purchase Requisitions")
            {
                RunObject = Page "Approved Purchase req Self";
            }
            action("Imprest Surrender")
            {
                Caption = 'Imprest Surrender';
                RunObject = Page "Imprest Accounting";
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
            action("Leave Applications")
            {
                Caption = 'Leave Applications';
                RunObject = Page "Leave Application List-Open";
            }
            group(Memo)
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
            group("Fleet Booking")
            {
                action("Fleet Booking(New)")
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
            group("Employee Requisitions")
            {
                Caption = 'Employee Requisition';
                action("Employee Requisitions(New)")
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
                action("Facilitation New")
                {
                    RunObject = Page 51523528;
                }
                action("Facilitation Pending Approval")
                {
                    RunObject = Page 51523530;
                }
                action("Facilitation Approved")
                {
                    RunObject = Page 51523531;
                }
            }
            group("Applications/Admissions")
            {
                action("Applications - Direct ")
                {
                    Image = NewCustomer;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page "Application Form Header list";
                }
                action("Applicant Admission Letters")
                {
                    Image = CustomerList;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Page 51523258;
                }
            }
            group("General Academics")
            {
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
            group("Periodic Functions")
            {
            }
        }
        area(sections)
        {
            group("Admissions/Applications")
            {
                Caption = 'Admissions/Applications';
                Image = RegisteredDocs;
                action("Online Applications")
                {
                    Caption = 'Online Applications';
                    //todo RunObject = Page 51523688;
                    RunObject = Page "Online Application List";
                }
                action(Applications)
                {
                    Caption = 'Applications';
                    RunObject = Page "Application Form Header list";
                }
                action("Dean'sCommitee")
                {
                    Caption = 'Dean''s Commitee';
                    RunObject = Page "Application Form Board Process";
                    Visible = false;
                }
                action("Application Pending App Fee")
                {
                    Caption = 'Application Pending App Fee';
                    RunObject = Page "Pending Payments List";
                }
                action("Application Pending Processing")
                {
                    Caption = 'Application Pending Processing';
                    RunObject = Page "Paid Applications List";
                }
                action("Application Pending Processing - Online")
                {
                    Caption = 'Application Pending Processing - Online';
                  //todo  RunObject = Page 51523687;
                }
                action("Registrar Approval")
                {
                    Caption = 'Registrar Approval';
                    RunObject = Page "Application Registrar Approval";
                    Visible = false;
                }
                action("Dean's Commitee")
                {
                    Caption = 'Dean''s Commitee';
                    RunObject = Page "Application Form Board Process";
                    Visible = false;
                }
                action("Provisional Admitted Students")
                {
                    Caption = 'Provisional Admitted Students';
                    RunObject = Page "Print Admission Letter";
                }
                action("Provisional Admitted-KSM")
                {
                    Caption = 'Provisional Admitted-KSM';
                    RunObject = Page "Print Admission Letter-KSM";
                }
                action("Rejected Applications")
                {
                    Caption = 'Rejected Applications';
                    RunObject = Page "Rejected Applications List";
                }
                action("Admitted Students")
                {
                    Caption = 'Admitted Students';
                    RunObject = Page "Admitted Students";
                }
                action("Admitted & Graduated Students")
                {
                    Caption = 'Admitted & Graduated Students';
                    RunObject = Page "Admitted & Graduated Students";
                }
            }
            group("Students Management")
            {
                Caption = 'Students Management';
                Image = ResourcePlanning;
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
                action("Student Billing-GSS")
                {
                    Caption = 'Student Billing-GSS';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List -GSS";
                }
                action("KUCCPS Data List")
                {
                    Caption = 'KUCCPS Data List';
                    Image = Registered;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "KUCCPS Data List";
                }
                action("Class Allowance Period")
                {
                    Caption = 'Class Allowance Period';
                    Image = Allocations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Class Allowance Period";
                }
                action(Programme)
                {
                    Caption = 'Programmes';
                    RunObject = Page "Programmes List";
                }
            }
            group(Alumini)
            {
                Caption = 'Alumini';
                Image = LotInfo;
                action("Student Aluminae")
                {
                    Caption = 'Student Aluminae';
                    RunObject = Page 51523054;
                }
                action("Dropped Students")
                {
                    Caption = 'Dropped Students';
                    RunObject = Page 51523056;
                }
            }
            group("Time Table")
            {
                Caption = 'Time Table';
                Image = Worksheets;
                action("Teaching Time Table")
                {
                    Caption = 'Teaching Time Table';
                    Image = Timeline;
                    Promoted = true;
                    PromotedCategory = New;
                    RunObject = Page 51523060;
                }
                action("Exam Time Table")
                {
                    Caption = 'Exam Time Table';
                    Image = Timeline;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 51523061;
                }
                action("SPP CLAIMS")
                {
                    RunObject = Page 51523511;
                }
                action("Special Exam Time Table")
                {
                    Caption = 'Special Exam Time Table';
                    Image = "Table";
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 51523062;
                }
            }
            group("Exam Management")
            {
                Caption = 'Exam Management';
                action("Approval Entries")
                {
                    Caption = 'Approval Entries';
                   //todo RunObject = Page "Approval Entries";
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approval Request Entries';
                   //todo RunObject = Page "Approval Request Entries";
                }
            }
            group(Clearances)
            {
                Caption = 'Student Clearance';
                Image = Intrastat;
                action("Clearance List")
                {
                    Caption = 'Clearance List';
                    RunObject = Page 51523047;
                }
            }
            group(Setups)
            {
                Caption = 'Setups';
                Image = Setup;
                action(Programmes)
                {
                    Caption = 'Programmes';
                    RunObject = Page "Programmes List";
                }
                action("Admissions Numbers")
                {
                    RunObject = Page 51523072;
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
                action("Request To Clear")
                {
                    RunObject = Page 51523428;
                }
                action("Student Clearance (Open)")
                {
                    RunObject = Page 51523421;
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page 51523521;
                }
                action("Students Pending Clearance")
                {
                    RunObject = Page 51523520;
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                    RunObject = Page "Approval Request Entries";
                }
            }
        }
        area(reporting)
        {
            group(Periodic)
            {
                Caption = 'Periodic Reports';
                group("Students Finance Reports")
                {
                    Image = Statistics;
                    action("Per Programme Balances")
                    {
                        Image = PrintInstallment;
                        Promoted = true;
                        RunObject = Report 51523007;
                    }
                    action("Course Registration Report")
                    {
                        Image = PrintExcise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523153;
                    }
                    action("Helb Data Report")
                    {
                        Image = PrintExcise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523140;
                    }
                    action("Registered Students Per Unit")
                    {
                        Image = PrintExcise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523166;
                    }
                    action("Class List All")
                    {
                        Caption = 'Class List';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523179;
                    }
                }
            }
        }
    }
}

profile Academic
{
    Description = 'Academic Role Center';
    RoleCenter = "CBSL Academic Role Center";
    Caption = 'Academic Role Center';
}

