page 51523267 "Examination Role Centre"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group("")
            {
                systempart(MyNotes;MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Individual Mark Sheet")
            {
                Caption = 'Individual Mark Sheet';
                Image = CapacityJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page 51523099;
            }
            action("Faculty Mark Sheet")
            {
                Caption = 'Faculty Mark Sheet';
                Image = CapacityJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page 51523104;
            }
            action("Officers Mark Approval")
            {
                Caption = 'Officers Mark Approval';
                Image = Worksheet;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page 51523105;
            }
            action("Exam Details")
            {
                Caption = 'Exam Details';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page 51523101;
            }
            group(Task)
            {
                Caption = 'Task';
                Image = Alerts;
                action("Export Scoresheet Diploma")
                {
                    Caption = 'Export Scoresheet Diploma';
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Process;
                  //todo  RunObject = XMLport 51523009;
                }
                action(Import_Exam_Results)
                {
                    Caption = 'Import Score Sheet';
                    Image = ImportCodes;
                    Promoted = true;
                    PromotedCategory = Process;
                    //todo RunObject = XMLport 51523011;
                }
                action("Sort Score Sheet By Admission No.")
                {
                    Caption = 'Sort Score Sheet By Admission No.';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523028;
                }
                action("Students Units Exemptions")
                {
                    Caption = 'Students Units Exemptions';
                    Image = ImportCodes;
                    Promoted = true;
                    PromotedCategory = Process;
                   //todo RunObject = XMLport 39006036;
                }
                action("Process Marks")
                {
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                   //todo RunObject = Report 39006097;
                }
                action("Release Online Results")
                {
                    Image = ReleaseShipment;
                    Promoted = true;
                    PromotedCategory = Process;
                   //todo RunObject = Page 52018861;
                }
            }
        }
        area(sections)
        {
            group(Examinations)
            {
                Caption = 'Examinations';
                action("Lecturer Units")
                {
                    Caption = 'Lecturer Units';
                    Image = Employee;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523268;
                }
                action("Programme List")
                {
                    Caption = 'Programme List';
                    RunObject = Page "Programmes List";
                }
                action("Programme Curriculumn")
                {
                    Caption = 'Programme Curriculumn';
                    RunObject = Page 51523331;
                }
                action("Exemptions Codes")
                {
                    RunObject = Page 51523271;
                }
                action("Grading System")
                {
                    Caption = 'Grading System';
                    Image = SetupColumns;
                    Promoted = true;
                    RunObject = Page 51523082;
                }
                action("Approval Entries")
                {
                    Caption = 'Approval Entries';
                   //todo RunObject = Page "Approval Entries";
                }
                action("Approval Request Entries")
                {
                    Caption = 'Approval Request Entries';
                  //todo  RunObject = Page "Approval Request Entries";
                }
            }
            group("GPA Result")
            {
                Caption = 'Examinations';
                action("GPA Results")
                {
                    Caption = 'GPA Results';
                    Image = AdjustEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523332;
                }
            }
            group("Students Management")
            {
                Caption = 'Students Management';
                Image = ResourcePlanning;
                action(Registration)
                {
                    Caption = 'Student Billing';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Registration List";
                }
                action("Student Information")
                {
                    Caption = 'Student Information';
                    RunObject = Page "Student List";
                }
                action("Admitted Students")
                {
                    RunObject = Page "Admitted Students";
                }
                action("Cards Register")
                {
                    RunObject = Page 51523582;
                }
                action(Programmes)
                {
                    Caption = 'Programmes';
                    RunObject = Page "Programmes List";
                }
            }
            group("Self Service")
            {
                Caption = 'Self Service';
                Image = SNInfo;
                action("Stores Requisitions")
                {
                    Caption = 'Stores Requisitions';
                    RunObject = Page "Store Requisitions List";
                }
                action("Purchase Requisition")
                {
                    Caption = 'Purchase Requisition';
                    RunObject = Page "Purchase requisition list";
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
                action("Student Clearance Open Exams")
                {
                    RunObject = Page 51523536;
                }
                action("Student Clearance Pending")
                {
                    RunObject = Page 51523520;
                }
                action("Clearance Requests to Approve")
                {
                    Caption = 'Clearance Requests to Approve';
                    RunObject = Page 51523669;
                }
                action("Pending My Approval")
                {
                    Caption = 'Pending My Approval';
                   //todo RunObject = Page "Requests to Approve";
                }
                action("My Approval requests")
                {
                    Caption = 'My Approval requests';
                   //todo RunObject = Page "Approval Request Entries";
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
        }
        area(reporting)
        {
            group("Examinations Reports")
            {
                group(BeforeExams)
                {
                    Caption = 'Before Exams';
                    Image = "Report";
                    action("Exam Card")
                    {
                        Caption = 'Exam Card';
                        Image = Card;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523105;
                    }
                    action("Students-Registered")
                    {
                        Caption = 'Students Registered';
                        Image = Registered;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523034;
                    }
                    action("Norminal Roll")
                    {
                        Caption = 'Norminal Roll';
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523006;
                    }
                    action("Class Status")
                    {
                        Caption = 'Class Status';
                        Image = "Report";
                        RunObject = Report 51523035;
                    }
                    action("Class/Exam Attendants List")
                    {
                        Image = Split;
                        Promoted = true;
                     //todo   RunObject = Report "Trial Balance"7390;
                    }
                    action("Exam Packaging Summary")
                    {
                        Caption = 'Exam Packaging Summary';
                        Image = Agreement;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523027;
                    }
                    action("Exam Dispatch List")
                    {
                        Caption = 'Exam Dispatch List';
                        Image = Delivery;
                        Promoted = true;
                        PromotedCategory = "Report";
                      //todo  RunObject = Report 70200;
                    }
                    action("Units Registration")
                    {
                        Image = "Report";
                      //todo  RunObject = Report 39005853;
                    }
                    action("Exam List - Balances")
                    {
                        Caption = 'Exam List - Balances';
                        Image = Balance;
                        RunObject = Report 51523037;
                    }
                }
                group(DuringExam)
                {
                    Caption = 'During Exam';
                    Image = Reconcile;
                    action("Exam Student Signatures")
                    {
                        Caption = 'Exam Student Signatures';
                        Image = Salutation;
                        RunObject = Report 51523038;
                    }
                }
                group(AfterExam)
                {
                    Caption = 'After Exams';
                    Image = "Report";
                    action("Score Sheet")
                    {
                        Caption = 'Score Sheet';
                        Image = Completed;
                        Promoted = true;
                        RunObject = Report 51523039;
                    }
                    action("<Report Result Slip>")
                    {
                        Caption = 'Result Slip';
                        Image = Split;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523036;
                    }
                    action("Diploma-Result Slip")
                    {
                        Caption = 'Diploma-Result Slip';
                        Image = Split;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523040;
                    }
                    action("Result Slip - Cert")
                    {
                        Caption = 'Result Slip - Cert';
                        Image = Split;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523041;
                    }
                    action("Result Slip - Scores")
                    {
                        Caption = 'Result Slip - Scores';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523042;
                    }
                    action("Result Slip - GPA")
                    {
                        Caption = 'Result Slip - GPA';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523043;
                    }
                    action("<Report Academic>")
                    {
                        Caption = 'Transcript-Diploma';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523055;
                    }
                    action("<Report Masters Academic Transcript>")
                    {
                        Caption = 'Transcript';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523044;
                    }
                    action("GPA Transcript Degree")
                    {
                        Caption = 'GPA Transcript Degree';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523156;
                    }
                    action("GPA Transcript Master")
                    {
                        Caption = 'GPA Transcript Master';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523157;
                    }
                    action("GPA Transcript Diploma")
                    {
                        Caption = 'GPA Transcript Diploma';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523158;
                    }
                    action("GPA Transcript Degree_EDU")
                    {
                        Caption = 'GPA Transcript Degree_EDU';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523160;
                    }
                    action("GPA Transcript Diploma_EDU")
                    {
                        Caption = 'GPA Transcript Diploma_EDU';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523164;
                    }
                    action("<Report ENVS Transcript>")
                    {
                        Caption = 'Transcript-BCOM';
                        Image = FixedAssets;
                        Promoted = true;
                        RunObject = Report 51523003;
                    }
                    action("Pass List")
                    {
                        Caption = 'Pass List';
                        Image = AdjustItemCost;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523046;
                    }
                    action("Special Exam List")
                    {
                        Caption = 'Special Exam List';
                        Image = AgreementQuote;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523050;
                    }
                    action("Supplementary List")
                    {
                        Caption = 'Supplementary List';
                        Image = AllocatedCapacity;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523051;
                    }
                    action("Deregistration List")
                    {
                        Caption = 'Deregistration List';
                        Image = Stop;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523049;
                    }
                    action("Fail List Per Cohort")
                    {
                        Caption = 'Fail List Per Cohort';
                        Image = AdjustVATExemption;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523047;
                        Visible = false;
                    }
                    action("Fail List General")
                    {
                        Caption = 'Fail List General';
                        Image = Aging;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523048;
                        Visible = false;
                    }
                    action("Graduation List")
                    {
                        Caption = 'Graduation List';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523052;
                    }
                    action("Graduation Award List")
                    {
                        Caption = 'Graduation Award List';
                        Image = Forecast;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523004;
                    }
                    action("Graduation Award List2")
                    {
                        Caption = 'Graduation Award List2';
                        Image = Forecast;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523024;
                    }
                    action("Award List Grouped")
                    {
                        Caption = 'Award List Grouped';
                        Image = Form;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523005;
                    }
                    action("Student Audit")
                    {
                        Caption = 'Student Audit';
                        Image = GainLossEntries;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523053;
                    }
                    action("Consolidated Marksheet")
                    {
                        Caption = 'Consolidated Marksheet';
                        Image = CompleteLine;
                        Promoted = true;
                        RunObject = Report 51523029;
                    }
                    action("Examination Audit")
                    {
                        Caption = 'Examination Audit';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523054;
                    }
                    action("Examination Audit - GPA")
                    {
                        Caption = 'Examination Audit - GPA';
                        Image = FixedAssets;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523062;
                    }
                    action("Graduation List-Contacts")
                    {
                        Caption = 'Graduation List-Contacts';
                        Image = ContactPerson;
                        RunObject = Report 51523056;
                    }
                    action("Process Online Results")
                    {
                        Caption = 'Process Online Results';
                        Image = Pause;
                        RunObject = Report 51523057;
                    }
                }
                action("Consolidated-Degree")
                {
                    Caption = 'Consolidated-Degree';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523030;
                }
                action("Consolidated-Diploma")
                {
                    Caption = 'Consolidated-Diploma';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523031;
                }
                action("Consolidated-Masters")
                {
                    Caption = 'Consolidated-Masters';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523032;
                }
                action("Consolidated-PHD")
                {
                    Caption = 'Consolidated-PHD';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523033;
                }
                action("Supplimentary-Degree")
                {
                    Caption = 'Supplimentary-Degree';
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523058;
                }
                action("Supplimentary-Diploma")
                {
                    Caption = 'Supplimentary-Diploma';
                    Image = Report2;
                    Promoted = true;
                    PromotedCategory = "Report";
                    RunObject = Report 51523059;
                }
                action("Exam Results")
                {
                    Caption = 'Exam Results';
                    RunObject = Report 51523150;
                }
                action("Examinition Results Award List")
                {
                    Caption = 'Examinition Results Award List';
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;
                    RunObject = Report 51523696;
                }
                action("Graduation List-All Programmes")
                {
                    Caption = 'Graduation List-All Programmes';
                    RunObject = Report 51523718;
                }
            }
            group(Periodic)
            {
                Caption = 'Periodic Reports';
                group("Academics Reports")
                {
                    Caption = 'Academics Reports';
                    Image = Departments;
                    action("Nominal Roll")
                    {
                        Image = DataEntry;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523106;
                    }
                    action("Admission Register")
                    {
                        Image = Apply;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523088;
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
                    action("Class List Without Fee")
                    {
                        RunObject = Report 51523179;
                    }
                    action("Class List Paid")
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
                        RunObject = Report 51523011;
                    }
                    action("Class List- Paid & Paid-NEW")
                    {
                        Caption = 'Class List- Paid & Allowed & Paid SPP';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523012;
                    }
                    action("Student List")
                    {
                        Image = ResourceJournal;
                        Promoted = true;
                        PromotedCategory = "Report";
                      //todo  RunObject = Report "Trial Balance"7000;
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
                    action("Course Registration Form")
                    {
                        Caption = 'Course Registration Form';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523017;
                    }
                    action("Course Registration report")
                    {
                        RunObject = Report 51523153;
                    }
                    action("Nominal Roll Exams")
                    {
                        Image = DataEntry;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523006;
                    }
                }
                group("Students Finance Reports")
                {
                    Image = Statistics;
                    action("Students Balances")
                    {
                        Image = PrintInstallment;
                        Promoted = true;
                       //todo RunObject = Report 39005911;
                    }
                    action("Per Programme Balances")
                    {
                        Image = PrintInstallment;
                        Promoted = true;
                        RunObject = Report 51523007;
                    }
                    action("Per Stage Balances")
                    {
                        Image = PrintInstallment;
                      //todo  RunObject = Report 39005923;
                    }
                    action("Students Faculty Income Summary")
                    {
                        Image = PrintInstallment;
                      //todo  RunObject = Report 39005912;
                    }
                }
                action("Lecturers Units")
                {
                    Image = Employee;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523268;
                }
            }
        }
        area(embedding)
        {
            action("Students List")
            {
                Caption = 'Students List';
                Image = UserSetup;
                RunObject = Page "Student List";
            }
            action("Student Card")
            {
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                //The property 'PromotedOnly' can only be set if the property 'Promoted' is set to 'true'
                //PromotedOnly = true;
                RunObject = Page 51523108;
            }
        }
    }
}

