page 51523108 "Student Exam List"
{
    Caption = 'All Students List';
    CardPageID = "Student Card Exams";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Customer;
    SourceTableView = WHERE("Customer Type"=CONST(Student),
                            Status=FILTER(Current|Registration));

    layout
    {
        area(content)
        {
            repeater(" ")
            {
                field("No.";Rec."No.")
                {
                }
                field(Name;Rec.Name)
                {
                }
                field(Balance;Rec.Balance)
                {
                }
                field(Address;Rec.Address)
                {
                }
                field("Address 2";Rec."Address 2")
                {
                    Caption = 'Town';
                }
                field("Phone No.";Rec."Phone No.")
                {
                }
                field(Gender;Rec.CBSLGender)
                {
                }
                field("Global Dimension 1 Code";Rec."Global Dimension 1 Code")
                {
                }
                field(Status;Rec.Status)
                {
                }
                field(Password;Rec.Password)
                {
                    Visible = false;
                }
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
                action("Tremester registration")
                {
                    Caption = 'Trimester Registration';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523046;
                    RunPageLink = "Student No."=FIELD("No.");
                }
                action("Student Units")
                {
                    Caption = 'Student Units';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523028;
                    RunPageLink = "Student No."=FIELD("No.");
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
                          Cust.SETFILTER(Cust."No.",Rec."No.") ;
                          IF Cust.FIND('-') THEN
                          REPORT.RUN(51523060,TRUE,TRUE,Cust);
                    end;
                }
                action(Picture)
                {
                    Caption = 'Photo';
                    Ellipsis = false;
                    Image = Picture;
                    Promoted = true;
                    PromotedIsBig = true;
                   //todoRunObject = Page 52017725;
                   //todo RunPageLink = Field1=FIELD("No.");
                }
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                   //todo RunObject = Page 124;
                    //todo RunPageLink = "Table Name"=CONST(Customer),
                    //               "No."=FIELD("No.");
                }
                action("Registration Details")
                {
                    Caption = 'Registration Details';
                    Image = Info;
                    RunObject = Page 51523025;
                    RunPageLink = "No."=FIELD("No.");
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
                        CourseReg.SETRANGE(CourseReg."Student No.",Rec."No.");
                        IF CourseReg.FIND('+') THEN BEGIN
                        CourseReg.Registered:=TRUE;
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
                        CourseReg.SETRANGE(CourseReg."Student No.",Rec."No.");
                        IF CourseReg.FIND('+') THEN BEGIN
                        CourseReg.Registered:=FALSE;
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
                        IF CONFIRM('Are you sure you want to mark this students as an alluminae?',TRUE) = TRUE THEN BEGIN
                        Rec.Status:=Rec.Status::Alluminae;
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

                trigger OnAction()
                begin
                    stud.RESET;
                    stud.SETRANGE(stud."No.",Rec."No.");
                    IF stud.FIND('+') THEN
                    REPORT.RUN(39006250,TRUE,FALSE,stud);
                end;
            }
            action("Student Transfer")
            {
                Image = TransferFunds;
                Promoted = true;
                //todo RunObject = Page 52017910;
                // RunPageLink = Field2=FIELD("No.");
            }
            action("Student Kin")
            {
                Image = CustomerContact;
                Promoted = true;
                RunObject = Page 51523029;
                RunPageLink = "Student No"=FIELD("No.");
            }
            action(Sponsors)
            {
                Image = CustomerCode;
                Promoted = true;
                RunObject = Page 51523030;
                RunPageLink = "Student No."=FIELD("No.");
            }
            action("Student Education History")
            {
                Image = History;
                Promoted = true;
                RunObject = Page 51523031;
                RunPageLink = "Student No."=FIELD("No.");
            }
            action("Student Disciplinary Details")
            {
                Image = Addresses;
                Promoted = true;
                RunObject = Page 51523032;
                RunPageLink = "Student No."=FIELD("No.");
            }
            action("Students Units Booking")
            {
                Image = ReceivableBill;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page 51523033;
                RunPageLink = Programme=FIELD("No.");
            }
            action("Student Units Exemptions")
            {
                Image = Reserve;
                Promoted = true;
                RunObject = Page 51523033;
                RunPageLink = "Student No."=FIELD("No.");
            }
            action("Student Results")
            {
                RunObject = Page 51523034;
                RunPageLink = "Posting Group"=FIELD("No.");
            }
        }
        area(reporting)
        {
            action(Statement)
            {
                Caption = 'Statement';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin

                      Cust.RESET;
                      Cust.SETFILTER(Cust."No.",Rec."No.");
                      REPORT.RUN(104,TRUE,TRUE,Cust);
                end;
            }
            action("Print Student ID")
            {
                Image = Card;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE("No.",Rec."No.");
                    StudentIDReport.SETTABLEVIEW(Rec);
                    StudentIDReport.RUN;
                end;
            }
            action("Exam Audit Report")
            {
                Image = Agreement;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    StudentUnit.RESET;
                    StudentUnit.SETRANGE("Student No.",Rec."No.");
                    StudentUnit.SETRANGE(Programme,Rec."Cleared Programme");
                    ExamAuditReport.SETTABLEVIEW(StudentUnit);
                    ExamAuditReport.RUN;
                end;
            }
            action(Transcript)
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Cust.RESET;
                    Cust.SETRANGE("Graduation Period",Rec."Graduation Period");
                    Cust.SETRANGE("Cleared Programme",Rec."Cleared Programme");
                    Cust.SETRANGE("Programme Filter",Rec."Cleared Programme");
                    Cust.SETRANGE("No.",Rec."No.");
                    TranscriptReport.SETTABLEVIEW(Cust);
                    TranscriptReport.RUN;
                end;
            }
            action("Graduation List")
            {
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Report 51523718;
            }
        }
    }

    var
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects.";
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
        VendLedg: Record "Vendor Ledger Entry";
        DVendLedg: Record "Detailed Vendor Ledg. Entry";
        VATEntry: Record "VAT Entry";
        CReg: Record "Course Registration";
        StudCharges: Record "Student Charges";
        CustLed2: Record "Cust. Ledger Entry";
        Receipt2: Record Receipt;
        Cont: Boolean;
        Cust: Record Customer;
        CustPostGroup: Record "Customer Posting Group";
        window: Dialog;
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Receipts: Record Receipt;
        CustLedg: Record "Cust. Ledger Entry";
        DueDate: Date;
        Sems: Record Semester;
        ChangeLog: Record "Change Log Entry";
        CurrentBal: Decimal;
        AccPayment: Boolean;
        SettlementType: Code[20];
        CustL: Record "Cust. Ledger Entry";
        Stages3: Record "Programme Stages";
        Units3: Record "Units/Subjects.";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Receipt3: Record Receipt;
        stud: Record Customer;
        StudentIDReport: Report "Student ID";
        ExamAuditReport: Report "Examination Audit_GPA";
        StudentUnit: Record "Student Units";
        TranscriptReport: Report "GPA Transcript-BLK";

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

    procedure SetSelection(var Cust: Record Customer)
    begin
        CurrPage.SETSELECTIONFILTER(Cust);
    end;
}

