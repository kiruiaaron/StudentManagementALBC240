page 51523024 "Student List"
{
    Caption = 'All Students List';
    CardPageID = "Student Registration";
    ApplicationArea = All;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    UsageCategory = Lists;
    SourceTable = 18;
    SourceTableView = WHERE("Customer Type" = CONST(Student));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(Balance; Rec.Balance)
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
                // field(Gender; Rec.Gender)
                // {
                // }//TODO
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                }
                // field(Status; Rec.Status)
                // {
                // }//TODO
                field("Application No"; Rec."Application No")
                {
                }
            }
            part("Class Allowance History"; "Class allowance for Student")
            {
                SubPageLink = "Student No" = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(CustomerStatisticsFactBox; "Customer Statistics FactBox")
            {
                Caption = 'Student Statistics';
                SubPageLink = "No." = FIELD("No."),
                              "Currency Filter" = FIELD("Currency Filter"),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
            }
            part(CustomerDetailsFactBox; "Customer Details FactBox")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Student Details';
                SubPageLink = "No." = FIELD("No."),
                              "Currency Filter" = FIELD("Currency Filter"),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter");
                Visible = false;
            }
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action("Course Registration")
                {
                    Caption = 'Course Registration';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Course Registration";
                    //TOODRunPageLink = "Student No." = FIELD("No.");
                }
                action("Student Units")
                {
                    Caption = 'Student Units';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Units";
                   //TODO RunPageLink = "Student No." = FIELD("No.");
                }
                action("Print Statement")
                {
                    Caption = 'Print Statement';
                    Image = CustomerLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;

                    trigger OnAction()
                    begin
                        Cust.RESET;
                        Cust.SETFILTER(Cust."No.", Rec."No.");
                        IF Cust.FIND('-') THEN
                            REPORT.RUN(51523060, TRUE, TRUE, Cust);
                        //50065 to 51523060 ken
                    end;
                }
                /*  action("Student ID Card")
                 {
                     Image = "Report";
                     Promoted = true;
                     PromotedCategory = "Report";

                     trigger OnAction()
                     begin
                         Rec.RESET;
                         Rec.SETRANGE("No.", Rec."No.");
                         Rec.StudentIDReport.SETTABLEVIEW(Rec);
                         Rec.StudentIDReport.RUN;
                     end;
                 } *///TODO
                action(Picture)
                {
                    Caption = 'Photo';
                    Ellipsis = false;
                    Image = Picture;
                    Promoted = true;
                    PromotedIsBig = true;
                    //TODO RunObject = Page 52017725;
                    //TODO RunPageLink = Field1 = FIELD("No.");
                }
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                  //TODO RunObject = Page 124;
                   //TODO RunPageLink = "Table Name" = CONST(Customer),"No." = FIELD("No.");
                }
                action("Registration Details")
                {
                    Caption = 'Registration Details';
                    Image = Info;
                    RunObject = Page "Student Registration";
                    RunPageLink = "No." = FIELD("No.");
                }
                action(Register)
                {
                    Caption = 'Register';
                    Image = Confirm;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Rec.CALCFIELDS("Balance (LCY)");
                        IF Rec."Balance (LCY)" > 0 THEN
                            //ERROR('You cannot register a student with a balance.');



                            CourseReg.RESET;
                        CourseReg.SETRANGE(CourseReg."Student No.", Rec."No.");
                        IF CourseReg.FIND('+') THEN BEGIN
                            CourseReg.Registered := TRUE;
                            CourseReg.MODIFY;
                        END;
                    end;
                }
                action("De-Register")
                {
                    Caption = 'De-Register';
                    Image = ChangeStatus;

                    trigger OnAction()
                    begin
                        CourseReg.RESET;
                        CourseReg.SETRANGE(CourseReg."Student No.", Rec."No.");
                        IF CourseReg.FIND('+') THEN BEGIN
                            CourseReg.Registered := FALSE;
                            CourseReg.MODIFY;
                        END;
                    end;
                }
                action("Mark As Alluminae")
                {
                    Caption = 'Mark As Alluminae';
                    Image = Status;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to mark this students as an alluminae?', TRUE) = TRUE THEN BEGIN
                            //TODO Rec.Status := Rec.Status::Alluminae;
                            Rec.MODIFY;
                        END;
                    end;
                }
            }
        }
        area(processing)
        {
            action("Student ID Card")
            {
                Caption = 'Student ID Card';
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    stud.RESET;
                    stud.SETRANGE(stud."No.", Rec."No.");
                    IF stud.FIND('+') THEN
                        REPORT.RUN(39006250, TRUE, FALSE, stud);
                end;
            }
            action("Student Transfer")
            {
                Image = TransferFunds;
                Promoted = true;
                // RunObject = Page 52017910;
                //TODO RunPageLink = Field2 = FIELD("No.");
            }
            action("Student Kin")
            {
                Image = CustomerContact;
                Promoted = true;
                RunObject = Page "Student Kin1";
                RunPageLink = "Student No" = FIELD("No.");
            }
            action(Sponsors)
            {
                Image = CustomerCode;
                Promoted = true;
                RunObject = Page "Student Sponsors Details";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Student Education History")
            {
                Image = History;
                Promoted = true;
                RunObject = Page "Student Education History";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Application History")
            {
                Image = Hierarchy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Application Form Header_View";
                RunPageLink = "Application No." = FIELD("Application No");
            }
            action("Student Disciplinary Details")
            {
                Image = Addresses;
                Promoted = true;
                RunObject = Page "Student Disciplinary Details1";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Student Leave application")
            {
                Promoted = true;
                RunObject = Page "Student Academic Leave List";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Students Units Booking")
            {
                Image = ReceivableBill;
                Promoted = true;
                PromotedIsBig = true;
                //RunObject = Page 39006263;
                //TODO RunPageLink = Field4 = FIELD("No.");
            }
            action("Student Units Exemptions")
            {
                Image = Reserve;
                Promoted = true;
                RunObject = Page "Student Units Exemptions";
                RunPageLink = "Student No." = FIELD("No.");
            }
            action("Student Results")
            {
                RunObject = Page "Exam Results List";
                RunPageLink = "Posting Group" = FIELD("No.");
            }
            action("Class Allowance Period")
            {
                Caption = 'Class Allowance Period';
                Image = Period;
                RunObject = Page "Class Allowance Period";
            }
        }
    }

    var
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Receipt: Record Receipt;
        ReceiptItems: Record "Receipt Items";
        GenSetUp: Record "General Set-Up";
        StudentCharges2: Record "Student Charges";
        CourseReg: Record "Course Registration";
        CurrentBill: Decimal;
        GLEntry: Record "G/L Entry";
        CustLed: Record "Cust. Ledger Entry";
        BankLedg: Record "Bank Account Ledger Entry";
        DCustLedg: Record "Detailed Cust. Ledg. Entry";
        PDate: Date;
        DocNo: Code[20];
        VendLedg: Record 25;
        DVendLedg: Record 380;
        VATEntry: Record 254;
        CReg: Record "Course Registration";
        StudCharges: Record "Student Charges";
        CustLed2: Record "Cust. Ledger Entry";
        Receipt2: Record Receipt;
        Cont: Boolean;
        Cust: Record Customer;
        CustPostGroup: Record 92;
        window: Dialog;
        //GLPosting: Codeunit 12;
        Receipts: Record Receipt;
        CustLedg: Record "Cust. Ledger Entry";
        DueDate: Date;
        Sems: Record Semester;
        ChangeLog: Record 405;
        CurrentBal: Decimal;
        AccPayment: Boolean;
        SettlementType: Code[20];
        CustL: Record "Cust. Ledger Entry";
        Stages3: Record "Programme Stages";
        Units3: Record "Units/Subjects";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Receipt3: Record Receipt;
        stud: Record Customer;
        StudentIDReport: Report "Student ID";

    procedure GetSelectionFilter(): Code[80]
    var
        Cust: Record Customer;
        FirstCust: Code[30];
        LastCust: Code[30];
        SelectionFilter: Code[250];
        CustCount: Integer;
        More: Boolean;
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
        CustCount := Cust.COUNT;
        IF CustCount > 0 THEN BEGIN
            Cust.FIND('-');
            WHILE CustCount > 0 DO BEGIN
                CustCount := CustCount - 1;
                Cust.MARKEDONLY(FALSE);
                FirstCust := Cust."No.";
                LastCust := FirstCust;
                More := (CustCount > 0);
                WHILE More DO
                    IF Cust.NEXT = 0 THEN
                        More := FALSE
                    ELSE
                        IF NOT Cust.MARK THEN
                            More := FALSE
                        ELSE BEGIN
                            LastCust := Cust."No.";
                            CustCount := CustCount - 1;
                            IF CustCount = 0 THEN
                                More := FALSE;
                        END;
                IF SelectionFilter <> '' THEN
                    SelectionFilter := SelectionFilter + '|';
                IF FirstCust = LastCust THEN
                    SelectionFilter := SelectionFilter + FirstCust
                ELSE
                    SelectionFilter := SelectionFilter + FirstCust + '..' + LastCust;
                IF CustCount > 0 THEN BEGIN
                    Cust.MARKEDONLY(TRUE);
                    Cust.NEXT;
                END;
            END;
        END;
        EXIT(SelectionFilter);
    end;

    procedure SetSelection(var Cust: Record 18)
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
    end;
}

