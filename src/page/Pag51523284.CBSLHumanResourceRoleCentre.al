page 51523284 "CBSL Human Resource RoleCentre"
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
                part("Employees Cue";51523282)
                {
                    ApplicationArea = Basic,Suite;
                    Caption = 'Employees Cue';
                }
                systempart(Outlook;Outlook)
                {
                }
            }
            group("  ")
            {
                systempart(Links;Links)
                {
                    Visible = false;
                }
                systempart(MyNotes;MyNotes)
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
            group("Employee Reports")
            {
                Caption = 'Employee Reports';
                Image = HumanResources;
                group(Employees)
                {
                    Caption = 'Employees';
                    Image = HRSetup;
                    action("Payroll Summary")
                    {
                        Image = DateRange;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523064;
                    }
                    action("Bank Summarized")
                    {
                        Image = BankAccountLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523065;
                    }
                    action("Payroll Summary II")
                    {
                        Image = ServiceTax;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523103;
                    }
                    action("Bank Advise Schedule")
                    {
                        Image = BankAccountStatement;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523067;
                    }
                    action("Statutory and Welf Deductions")
                    {
                        Caption = 'Statutory and Welf Deductions';
                        Image = TaxDetail;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523107;
                    }
                    action("Union Contributions")
                    {
                        Caption = 'Union Contributions';
                        Image = ResourceCosts;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523068;
                    }
                    action(NHIF)
                    {
                        Caption = 'NHIF';
                        Image = StatisticsGroup;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523069;
                    }
                    action(NSSF)
                    {
                        Image = ResourceJournal;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523070;
                    }
                    action("Pension Company")
                    {
                        Image = Company;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523071;
                    }
                    action("Monthly PAYE Report")
                    {
                        Image = Register;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523072;
                    }
                    action("Staff A/C's")
                    {
                        Caption = 'Staff A/C''s';
                        Image = CustomerLedger;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523073;
                    }
                    action("Earning/Deduction Analysis")
                    {
                        Image = AnalysisView;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523074;
                    }
                    action("Earning/Deduction Analysis II")
                    {
                        Image = AnalysisViewDimension;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523075;
                    }
                    action("Payment Schedule")
                    {
                        Image = PaymentHistory;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523076;
                    }
                    action("Payment ScheduleII")
                    {
                        Caption = 'Payment Schedule II';
                        Image = PaymentForecast;
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523077;
                    }
                    action("KRA Paye")
                    {
                        Caption = 'KRA Paye';
                        Image = TaxPayment;
                      //TODO  RunObject = XMLport 51523006;
                    }
                    action("P9 Form")
                    {
                        Image = TaxPayment;
                        Promoted = true;
                        RunObject = Report 51523108;
                    }
                    action("Payroll Journal")
                    {
                        Image = JobJournal;
                        Promoted = true;
                        RunObject = Report 51523109;
                    }
                    action("Employee&qualification")
                    {
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        PromotedOnly = true;
                        RunObject = Report 51523110;
                    }
                    action("Employee&List")
                    {
                        Caption = 'Employee List';
                        Image = Employee;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Page 51523188;
                    }
                    action("Employee - Misc. Article Info.")
                    {
                        Caption = 'Employee - Misc. Article Info.';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 5202;
                    }
                    action("Employee - Relatives")
                    {
                        Caption = 'Employee - Relatives';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 5208;
                    }
                    action("Employee - Staff Absences")
                    {
                        Caption = 'Employee - Staff Absences';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 5204;
                    }
                    action("Employee - Unions")
                    {
                        Caption = 'Employee - Unions';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 5211;
                    }
                    action("Employee Beneficiaries")
                    {
                        Caption = 'Employee Beneficiaries';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523111;
                    }
                    action("<Report Employee - Contacts>")
                    {
                        Caption = 'Employee - Contracts';
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523112;
                    }
                    // separator()
                    // {
                    // }
                    action("Employee Qualification")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523110;
                    }
                    action("Employee Contacts Report")
                    {
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        RunObject = Report 51523112;
                    }
                    action("Job Description")
                    {
                        Caption = 'Job Description';
                        Image = "Report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523117;
                    }
                    action("HR Employee List")
                    {
                        Caption = 'HR Employee List';
                        Image = Report2;
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523120;
                    }
                }
                action("Performance Report - Individual")
                {
                    Caption = 'Performance Report - Individual';
                    RunObject = Report 51523240;
                }
                action("Performance Report - Department")
                {
                    Caption = 'Performance Report - Department';
                    RunObject = Report 51523242;
                }
                action("Performance Report - Divisional")
                {
                    Caption = 'Performance Report - Divisional';
                    RunObject = Report 51523243;
                }
                action("Performance Report - Corporate")
                {
                    Caption = 'Performance Report - Corporate';
                    RunObject = Report 51523244;
                }
            }
            group(Leaves)
            {
                Caption = 'Leave';
                Image = Travel;
                group(Leavess)
                {
                    Caption = 'Leave';
                    action("Leave Calender")
                    {
                        RunObject = Page 7600;
                    }
                    action("Employee Leaves")
                    {
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = "Report";
                        //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedIsBig = true;
                        RunObject = Report 51523218;
                    }
                    action("Leave Balances")
                    {
                        RunObject = Report 51523128;
                    }
                    action("Leave Transactions")
                    {
                        RunObject = Report 51523129;
                    }
                    action("Leave&Earned To Date")
                    {
                        Caption = 'Leave Earned To Date';
                        Image = Calculate;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Process;
                        RunObject = Report 51523131;
                    }
                    action("Leave&Applications")
                    {
                        Caption = 'Leave Applications';
                        RunObject = Report 51523130;
                    }
                    action("Reset Portal Password")
                    {
                        Image = "report";
                        Promoted = true;
                        PromotedCategory = "Report";
                        PromotedIsBig = true;
                        RunObject = Report 51523127;
                    }
                }
            }
            group(Companies)
            {
                Caption = 'Companies';
                // group()
                // {
                // }
            }
        }
        area(sections)
        {
            group(Payrolls)
            {
                Caption = 'Payroll';
                Image = ResourcePlanning;
                action("Employee Salary")
                {
                    Caption = 'Employee Salary';
                    RunObject = Page 51523224;
                }
                action("Archived Employees")
                {
                    Caption = 'Archived Employees';
                    RunObject = Page 51523229;
                }
            }
            group(EmployeeMan)
            {
                Caption = 'Employee Manager';
                Image = HumanResources;
                action("Employee List")
                {
                    Caption = 'Employee List';
                    Image = Employee;
                    RunObject = Page 51523188;
                }
                action("Absence Registration ")
                {
                    Image = Employee;
                    RunObject = Page 5212;
                }
                action("Reset HR Password")
                {
                    RunObject = Report 51523127;
                }
            }
            group(LeaveMan)
            {
                Caption = 'Leave Management';
                Image = Capacities;
                action("Leave Applications")
                {
                    Caption = 'Leave Applications';
                    Image = Register;
                    Promoted = true;
                    RunObject = Page "Leave Application List-Open";
                }
                action("Employee Leave Balances")
                {
                    Caption = 'Employee Leave Balances';
                    RunObject = Page 51523202;
                }
                action("Leave Applications & Approval")
                {
                    Caption = 'Leave Applications & Approval';
                    Image = Approvals;
                    Promoted = true;
                    RunObject = Page 51523214;
                }
                action("Leave Adjustments")
                {
                    Caption = 'Leave Adjustments';
                    Image = AdjustItemCost;
                    Promoted = true;
                    RunObject = Page 51523340;
                }
                action("Posted Leave Adjustments")
                {
                    Caption = 'Posted Leave Adjustments';
                    Image = AdjustItemCost;
                    Promoted = true;
                    RunObject = Page 51523341;
                }
            }
            group(JobMan)
            {
                Caption = 'Jobs Management';
                Image = Job;
                action("Jobs List")
                {
                    Caption = 'Jobs List';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523173;
                }
                action("Vacant Positions")
                {
                    Caption = 'Vacant Positions';
                    RunObject = Page 51523184;
                }
                action("Over Staffed Positions")
                {
                    Caption = 'Over Staffed Positions';
                    RunObject = Page 51523185;
                }
            }
            group(Recruit)
            {
                Caption = 'Recruitment Management';
                Image = Payables;
                action("Employee&Requisition")
                {
                    Caption = 'Employee Requisition';
                    RunObject = Page "Employee Requisitions";
                }
                action("Approved Employee Requisition")
                {
                    Caption = 'Approved Employee Requisition';
                    RunObject = Page 51523452;
                }
                action("Job Advert")
                {
                    Caption = 'Job Advert';
                    RunObject = Page 51523289;
                }
                action(Longlisting)
                {
                    Caption = 'Longlisting';
                    RunObject = Page 51523447;
                }
                action(Shortlisting)
                {
                    Caption = 'Shortlisting';
                    RunObject = Page 51523480;
                }
                action("Interview Invitations")
                {
                    Caption = 'Interview Invitations';
                    RunObject = Page 51523483;
                }
                action(Interviews)
                {
                    Caption = 'Interviews';
                    RunObject = Page 51523488;
                }
                action("Recruitment List")
                {
                    Caption = 'Recruitment List';
                    RunObject = Page 51523285;
                    Visible = false;
                }
                action(ShortlistingCriteria)
                {
                    Caption = 'Shortlisting Criteria';
                    Image = Segment;
                    RunObject = Page 51523286;
                    Visible = false;
                }
            }
            group(Welfare)
            {
                Caption = 'Welfare Management';
                Image = Capacities;
            }
            group("Disciplinary Management")
            {
                Caption = 'Disciplinary Management';
                Image = Intrastat;
                action("Employee Disciplinary Cases")
                {
                    Caption = 'Employee Disciplinary Cases';
                    RunObject = Page 51523219;
                }
                action("Other Incidents")
                {
                    Caption = 'Other Incidents';
                    RunObject = Page 51523295;
                }
            }
            group("Performance Management")
            {
                Caption = 'Performance Management';
                action("Employee Appraisal")
                {
                    Caption = 'Employee Appraisal';
                    RunObject = Page 51523665;
                }
                action("Probation Appraisal")
                {
                    Caption = 'Probation Appraisal';
                    RunObject = Page 51523670;
                }
            }
            group("Confirmation Appraisal")
            {
                Caption = 'Confirmation Appraisal';
            }
            group(Train)
            {
                Caption = 'Training Management';
                Image = HumanResources;
                action("Training Needs")
                {
                    Caption = 'Training Needs';
                    RunObject = Page 51523221;
                }
                action("Employee Skill Plan")
                {
                    Caption = 'Employee Skill Plan';
                    RunObject = Page 51523222;
                }
                action("Training Requests")
                {
                    Caption = 'Training Requests';
                    RunObject = Page 51523401;
                }
                action("Approved Training Applications")
                {
                    Caption = 'Approved Training Applications';
                    RunObject = Page 51523405;
                }
                action("Approved Training Evaluations")
                {
                    Caption = 'Approved Training Evaluations';
                    RunObject = Page 51523407;
                }
            }
            group(exitInterview)
            {
                Caption = 'Exit Interviews';
                Image = Alerts;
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
            action("<Page Imprests List>")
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
            action("Imprest Surrender Pending")
            {
                RunObject = Page "Imprest Accounting-Pending App";
            }
            action("Imprest Surrender Approved")
            {
                RunObject = Page "Imprest Accounting-Approved";
            }
            action("<Page Leave Applications>")
            {
                Caption = 'Leave Applications';
                RunObject = Page "Leave Application List-Open";
            }
            action("Pending My Approval")
            {
                Caption = 'Pending My Approval';
              //todo  RunObject = Page "Requests to Approve";
            }
            action("My Approval requests")
            {
                Caption = 'My Approval requests';
              //todo  RunObject = Page "Approval Request Entries";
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
                action("All Leaves Open")
                {
                    RunObject = Page 51523544;
                }
                action("All Leave Pending")
                {
                    RunObject = Page 51523545;
                }
                action("All leave Approved")
                {
                    RunObject = Page 51523546;
                }
            }
            group("Memo&Requistion")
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
                action("Employee Req All New")
                {
                    RunObject = Page 51523578;
                }
                action("Employee Requisitions")
                {
                    RunObject = Page "Employee Requisitions";
                }
                action("Employee Requisitions Pending")
                {
                    RunObject = Page "Employee Requisitions Pending";
                }
                action("Employee Req All Pending")
                {
                    RunObject = Page 51523577;
                }
                action("Employee Req All Approved")
                {
                    RunObject = Page 51523576;
                }
                action("Employee Requisitions Approved")
                {
                    RunObject = Page "Employee Requisitions Approved";
                }
                action("Pending Employee Requisitions")
                {
                    RunObject = Page 51523451;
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
            group("Memo Requistion")
            {
            }
            action("Memo Pending Approval")
            {
                RunObject = Page "Memo Pending Approval List";
            }
            action("Memo Approved")
            {
                RunObject = Page "Memo Approved List";
            }
            action("Memo New")
            {
                RunObject = Page "Memo List";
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
        }
        area(processing)
        {
            group("Company&Information")
            {
                Caption = 'Company Information';
                group("Company Information")
                {
                    Image = LotInfo;
                    action("Company Informations")
                    {
                        Caption = 'Company Information';
                        Image = CompanyInformation;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page 1;
                    }
                    action(Dimensions)
                    {
                        Caption = 'Dimensions';
                        Image = Dimensions;
                        Promoted = true;
                        RunObject = Page Dimensions;
                    }
                    action("G/L Budgets")
                    {
                        Caption = 'G/L Budgets';
                        Image = GL;
                        Promoted = true;
                        RunObject = Page "G/L Budget Names";
                    }
                    action("Board of Directors")
                    {
                        Caption = 'Board of Directors';
                        Image = PersonInCharge;
                        Promoted = true;
                        RunObject = Page 51523171;
                    }
                    action("Base Calendar List")
                    {
                        Caption = 'Base Calendar List';
                        Image = Calendar;
                        Promoted = true;
                        RunObject = Page 7601;
                    }
                    action("Vendors & Service Providers")
                    {
                        Caption = 'Vendors & Service Providers';
                        Image = Vendor;
                        Promoted = true;
                       //todo RunObject = Page "Vendor List";
                    }
                    action("HR Posting Groups")
                    {
                        Caption = 'HR Posting Groups';
                        Image = HRSetup;
                        Promoted = true;
                        RunObject = Page 51523172;
                    }
                }
            }
            group(Job)
            {
                Caption = 'Jobs';
                Image = Job;
                group(Jobs)
                {
                    Image = Job;
                    action("Job Positions")
                    {
                        RunObject = Page 51523249;
                    }
                    action("Position Supervised")
                    {
                        Caption = 'Position Supervised';
                        Image = Position;
                        Promoted = true;
                        RunObject = Page 51523176;
                    }
                    action("Job Specification")
                    {
                        Caption = 'Job Specification';
                        Image = Status;
                        Promoted = true;
                        RunObject = Page 51523178;
                    }
                    action("Key Responsibilities")
                    {
                        Caption = 'Key Responsibilities';
                        Image = ResourceSkills;
                        Promoted = true;
                        RunObject = Page 51523181;
                    }
                    action("Job Working Relationships")
                    {
                        Caption = 'Job Working Relationships';
                        Image = Relationship;
                        Promoted = true;
                        RunObject = Page 51523182;
                    }
                }
                group(Setup)
                {
                    Caption = 'Job Setup';
                    Image = Setup;
                    action(Grades)
                    {
                        Caption = 'Grades';
                        Image = Grid;
                        Promoted = true;
                        RunObject = Page 51523186;
                    }
                    action(Category)
                    {
                        Caption = 'Category';
                        Image = Category;
                        Promoted = true;
                        RunObject = Page 51523187;
                    }
                    action(Qualification)
                    {
                        Caption = 'Qualifications';
                        Image = QualificationOverview;
                        Promoted = true;
                        RunObject = Page 5205;
                    }
                }
            }
            group("Employee Manager")
            {
                Image = Administration;
                action(Qualifications)
                {
                    Caption = 'Qualifications';
                    Image = QualificationOverview;
                    Promoted = true;
                    RunObject = Page 51523193;
                }
                group(SetupEM)
                {
                    Caption = 'Employee Setup';
                    Image = HRSetup;
                    action(Numbering)
                    {
                        Caption = 'Numbering';
                        Image = NumberSetup;
                        Promoted = true;
                        RunObject = Page 51523210;
                    }
                    action("Tribe List")
                    {
                        Caption = 'Tribe List';
                        Image = Tools;
                        Promoted = true;
                        RunObject = Page 51523211;
                    }
                    action("Causes of Absence")
                    {
                        Caption = 'Causes of Absence';
                        Image = Absence;
                        Promoted = true;
                        RunObject = Page 5210;
                    }
                    action("Causes of Inactivity")
                    {
                        Caption = 'Causes of Inactivity';
                        Image = "Action";
                        Promoted = true;
                        RunObject = Page 5214;
                    }
                    action("Grounds for Termination")
                    {
                        Caption = 'Grounds for Termination';
                        Image = CancelLine;
                        Promoted = true;
                        RunObject = Page 5215;
                    }
                    action("Employment Contracts")
                    {
                        Caption = 'Employment Contracts';
                        Image = ContractPayment;
                        Promoted = true;
                        RunObject = Page 5217;
                    }
                    action("Misc. Articles")
                    {
                        Caption = 'Misc. Articles';
                        Image = Map;
                        Promoted = true;
                        RunObject = Page 5218;
                    }
                    action(Confidential)
                    {
                        Caption = 'Confidential';
                        Image = Completed;
                        Promoted = true;
                        RunObject = Page 5220;
                    }
                    action("Notice Period")
                    {
                        Caption = 'Notice Period';
                        Image = Period;
                        Promoted = true;
                        RunObject = Page 51523212;
                    }
                    action("Drivers Licence")
                    {
                        Caption = 'Drivers Licence';
                        Image = Document;
                        Promoted = true;
                        RunObject = Page 51523200;
                    }
                    action("Contract Types")
                    {
                        Caption = 'Contract Types';
                        Image = Tools;
                        Promoted = true;
                        RunObject = Page 51523201;
                    }
                }
            }
            group(Performance)
            {
                Caption = 'Performance';
                group(SetupPM)
                {
                    Caption = 'Performance Setup';
                    Image = ResourcePlanning;
                    action("Appraisal Types")
                    {
                        Caption = 'Appraisal Types';
                        Image = TaxSetup;
                        Promoted = true;
                        RunObject = Page 51523398;
                    }
                    action("Appraisal Periods")
                    {
                        Caption = 'Appraisal Periods';
                        Image = PeriodEntries;
                        Promoted = true;
                        RunObject = Page 51523397;
                    }
                    action("Proffesional Goals")
                    {
                        Image = PeriodEntries;
                        RunObject = Page 51523396;
                    }
                    action("Approval Workflow")
                    {
                        Image = PeriodEntries;
                        RunObject = Page 51523399;
                    }
                    action("Qualitative Goals")
                    {
                        Image = PeriodEntries;
                        RunObject = Page 51523395;
                    }
                    action("Departmental Objectives")
                    {
                        Caption = 'Departmental Objectives';
                        Image = Agreement;
                        Promoted = true;
                        RunObject = Page 51523380;
                    }
                    action("VC_DVC Appraisal Comments")
                    {
                        RunObject = Page 51523662;
                    }
                    action("VC_DVC Reportees")
                    {
                        RunObject = Page 51523663;
                    }
                }
                group("Probation Appraisal Setup")
                {
                    Caption = 'Probation Appraisal Setup';
                    Image = ResourcePlanning;
                    action("Probation Qualitative Goals")
                    {
                        RunObject = Page 51523677;
                    }
                    action("Probation Dpt Objective Setup")
                    {
                        RunObject = Page 51523676;
                    }
                    action("Probation Competency Setup")
                    {
                        RunObject = Page 51523680;
                    }
                }
            }
            group("Leave App")
            {
                Image = LotInfo;
                group(SetupLM)
                {
                    Caption = 'Leave Setup';
                    Image = HRSetup;
                    action("Leave Types")
                    {
                        Caption = 'Leave Types';
                        Image = LiFo;
                        Promoted = true;
                        RunObject = Page 51523217;
                    }
                    action("Leave Entitlement/Balance")
                    {
                        Caption = 'Leave Entitlement/Balance';
                        Image = LineReserve;
                        Promoted = true;
                        RunObject = Page 51523202;
                    }
                    action("Leave Earned To Date")
                    {
                        Caption = 'Leave Earned To Date';
                        Image = DataEntry;
                        RunObject = Page 51523210;
                    }
                    action(Holidays)
                    {
                        Caption = 'Holidays';
                        Image = Holiday;
                        Promoted = true;
                        RunObject = Page 51523218;
                    }
                    action("Base Calenda")
                    {
                        Caption = 'Base Calenda';
                        Image = Calculate;
                        Promoted = true;
                        RunObject = Page 7601;
                    }
                }
            }
            group(Disciplinary)
            {
                Caption = 'Disciplinary';
                group(SetupDM)
                {
                    Caption = 'Disciplinary Setup';
                    Image = Setup;
                }
            }
            group(Training)
            {
                Image = HumanResources;
                group(SetupT)
                {
                    Caption = 'Training Setup';
                    Image = HRSetup;
                    action("External Trainers")
                    {
                        Caption = 'External Trainers';
                        Image = Vendor;
                        Promoted = true;
                     //todo   RunObject = Page "Vendor List";
                    }
                }
            }
            group("Recruitment ")
            {
                Image = Reconcile;
            }
            group(Payroll)
            {
                Image = Payables;
                action("Human Resources Setup")
                {
                    Caption = 'Human Resources Setup';
                    Image = HRSetup;
                    Promoted = true;
                    RunObject = Page 5233;
                }
                group("Payroll Setup")
                {
                    Image = HRSetup;
                    action("Employee Posting Group")
                    {
                        Caption = 'Employee Posting Group';
                        Image = PostedVoucherGroup;
                        Promoted = true;
                        RunObject = Page 51523232;
                    }
                    action("Bracket Tables")
                    {
                        Caption = 'Bracket Tables';
                        Image = "Table";
                        Promoted = true;
                        RunObject = Page 51523233;
                    }
                    action("Tax Table")
                    {
                        Caption = 'Tax Table';
                        Image = "Table";
                        Promoted = true;
                        RunObject = Page 51523234;
                    }
                    action(Earnings)
                    {
                        Caption = 'Earnings';
                        Image = Agreement;
                        Promoted = true;
                        RunObject = Page 51523235;
                    }
                    action(Deductions)
                    {
                        Caption = 'Deductions';
                        Image = ExportShipment;
                        Promoted = true;
                        RunObject = Page 51523227;
                    }
                    action("Pay Periods")
                    {
                        Caption = 'Pay Periods';
                        Image = Period;
                        Promoted = true;
                        RunObject = Page 51523236;
                    }
                    action("Employee Bank List")
                    {
                        Caption = 'Employee Bank List';
                        Image = BankAccount;
                        Promoted = true;
                        RunObject = Page 51523237;
                    }
                    action("Salary Category")
                    {
                        Caption = 'Salary Category';
                        Image = Category;
                        Promoted = true;
                        RunObject = Page 51523187;
                    }
                }
            }
        }
    }
}

profile "Human Resource"
{
    Description = 'Human Resource Role Center';
    RoleCenter = "CBSL Human Resource RoleCentre";
    Caption = 'Human Resource Role Center';
}

