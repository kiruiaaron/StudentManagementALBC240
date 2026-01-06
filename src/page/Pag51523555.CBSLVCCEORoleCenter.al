

page 51523555 "CBSL VC/CEO Role Center"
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
                part("Pending Approvals"; "Pending approvals Cues")
                {
                }
                part("Students Cue"; "Students Cue")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Students Cue';
                }
                part("Applications Cue"; "Applications Cue")
                {
                    ApplicationArea = Basic, Suite;
                }
                systempart(Outlook; Outlook)
                {
                }
            }
            group("  ")
            {
                systempart(MyNotes; MyNotes)
                {
                    Visible = true;
                }
                part("Admitted Students-RC"; "Admitted Students-RC")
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
                }
                action("Course Reg_Paid")
                {
                    Image = PaymentPeriod;
                    Promoted = true;
                    PromotedIsBig = true;
                    RunObject = Report "Course Reg_Balances";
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
                        RunObject = Page "Graduation Charges (Unposted)";
                    }
                    action("Lecturer units")
                    {
                        Image = TilePeople;
                        Promoted = false;
                        RunObject = Page "Lecturers Units";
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
            action("Leave Applications")
            {
                Caption = 'Leave Applications';
                RunObject = Page "Leave Application List-Open";
            }
            group("Employee Salary")
            {
                action("Employee Salary List")
                {
                    RunObject = Page "Employee Payroll ListVC";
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
            }
            group("Facilitation And Sundry")
            {
                action("Facilitation New")
                {
                    RunObject = Page "Petty Cash-Open";
                }
                action("Facilitation Pending Approval")
                {
                    RunObject = Page "Petty Cash-Pending";
                }
                action("Facilitation Approved")
                {
                    RunObject = Page "Petty Cash-Approved";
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
                    RunObject = Page "Print Admission Letters Direct";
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
                    RunObject = Page "Online Application List";
                }
                action(Applications)
                {
                    Caption = 'Applications';
                    RunObject = Page "Application Form Header list";
                }
                action("Dean's-Commitee")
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
                    RunObject = Page "Aluminae List";
                }
                action("Dropped Students")
                {
                    Caption = 'Dropped Students';
                    RunObject = Page "Dropped Student List";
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
                    RunObject = Page "Manual Time Table";
                }
                action("Exam Time Table")
                {
                    Caption = 'Exam Time Table';
                    Image = Timeline;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Exam Time Table";
                }
                action("Special Exam Time Table")
                {
                    Caption = 'Special Exam Time Table';
                    Image = "Table";
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Supp Exam Time Table";
                }
            }
            group("Exam Management")
            {
                Caption = 'Exam Management';
                action("Approval Entries")
                {
                    Caption = 'Approval Entries';
                    RunObject = Page "Approval Entries";
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approval Request Entries';
                  //todo  RunObject = Page "Approval Request Entries";
                }
            }
            group(Clearances)
            {
                Caption = 'Student Clearance';
                Image = Intrastat;
                action("Clearance List")
                {
                    Caption = 'Clearance List';
                    RunObject = Page "Clearance List";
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
                    RunObject = Page "Admission Number Setup";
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
                action("Request To Clear")
                {
                    RunObject = Page "Clearance Approval Entries";
                }
                action("Student Clearance (Open)")
                {
                    RunObject = Page "ACA-Student Clearance (Open)";
                }
                action("Student Clearance (Cleared)")
                {
                    RunObject = Page "ACA-Student Clearance (Approv)";
                }
                action("Students Pending Clearance")
                {
                    RunObject = Page "ACA-Student Clearance (Pending";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                  //todo  RunObject = Page "Approval Request Entries";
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
                        RunObject = Report "Summary Enrollment - Programme";
                    }
                    action("Course Registration Report")
                    {
                        Image = PrintExcise;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report "Course Registration Report";
                    }
                }
            }
        }
    }
}

profile "VC/CEO"
{
    Description = 'VC/CEO Role Center';
    RoleCenter = "CBSL VC/CEO Role Center";
    Caption = 'VC/CEO Role Center';
}

