page 51523025 "Student Registration"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = 18;
    SourceTableView = WHERE("Customer Type"=CONST(Student));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = GStudCardEditable;
                field("No.";Rec."No.")
                {
                    Caption = 'No.(*)';
                    Editable = false;
                }
                field(Name;Rec.Name)
                {
                    Editable = true;

                    trigger OnValidate()
                    begin

                         IF UserRec.GET(USERID) THEN BEGIN
                         IF UserRec."Can Edit Student Reg"=FALSE THEN ERROR('Please note that you dont have the rights to change student details');
                         IF CONFIRM('Do you really want to Change details ') THEN BEGIN


                         END ELSE BEGIN
                         ERROR('Please note that you dont have the rights change student details');
                         END;
                         END ELSE BEGIN
                         ERROR('Please note that you dont have the rights to change student details');
                         END;
                    end;
                }
                field("ID No";Rec."ID No.")
                {
                    Editable = true;

                    trigger OnValidate()
                    begin
                        IF UserRec.GET(USERID) THEN BEGIN
                         IF UserRec."Can Edit Student Reg"=FALSE THEN ERROR('Please note that you dont have the rights to change student details');
                         IF CONFIRM('Do you really want to Change details ') THEN BEGIN


                         END ELSE BEGIN
                         ERROR('Please note that you dont have the rights change student details');
                         END;
                         END ELSE BEGIN
                         ERROR('Please note that you dont have the rights to change student details');
                         END;
                    end;
                }
                field("Passport No";Rec."Passport No.")
                {
                    Importance = Additional;
                }
                field("Birth Cert";Rec."Birth Cert")
                {
                    Importance = Additional;
                }
                field("KNEC No";Rec."KNEC No")
                {
                    Importance = Additional;
                }
                field("Date Registered";Rec."Date Registered")
                {
                    Editable = false;
                }
                field("JKUAT No";Rec."JKUAT Code")
                {
                    Importance = Additional;
                }
                field("UNISA No";Rec."UNISA No")
                {
                    Importance = Additional;
                }
                field("Application No";Rec."Application No")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Payments By";Rec."Payments By")
                {
                    Importance = Additional;
                }
                field("Intake Period";Rec."Intake Period")
                {
                }
                field("Allow Entrance From";Rec."Allow Entrance From")
                {
                    Editable = false;
                }
                field("Allow Entrance To";Rec."Allow Entrance To")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code";Rec."Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code";Rec."Global Dimension 2 Code")
                {
                }
                field(Citizenship;Rec.Citizenship)
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Gender;Rec.CBSLGender)
                {
                    Editable = true;
                    Importance = Additional;
                }
                field("Date Of Birth";Rec."Date Of Birth")
                {
                    Importance = Additional;
                }
                field("Marital Status";Rec."Marital Status")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Religion;Rec.Religion)
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Customer Posting Group";Rec."Customer Posting Group")
                {
                    Caption = 'Posting Group';
                    Editable = false;
                    Importance = Additional;
                }
                field(Blocked;Rec.Blocked)
                {
                    Importance = Additional;
                }
                field(Status;Rec.Status)
                {

                    trigger OnValidate()
                    begin
                         IF Rec.Status=Rec.Status::Leave THEN BEGIN
                       Rec.TESTFIELD("Leave From");
                       Rec.TESTFIELD("Leave To");
                          END;
                    end;
                }
                field("Student Type";Rec."Student Type")
                {
                    Importance = Additional;
                }
                field("Library Membership";Rec."Library Membership")
                {
                    Importance = Additional;
                }
                field("Caution Money Refunded";Rec."Caution Money Refund")
                {
                    Importance = Additional;
                }
                field("Caution Money Refund Date";Rec."Caution Money Refund Date")
                {
                    Importance = Additional;
                }
                field("Balance (LCY)";Rec."Balance (LCY)")
                {
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
                        CustLedgEntry: Record "Cust. Ledger Entry";
                    begin
                        DtldCustLedgEntry.SETRANGE("Customer No.",Rec."No.");
                        Rec.COPYFILTER("Global Dimension 1 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 1");
                        Rec.COPYFILTER("Global Dimension 2 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 2");
                        Rec.COPYFILTER("Currency Filter",DtldCustLedgEntry."Currency Code");
                        CustLedgEntry.DrillDownOnEntries(DtldCustLedgEntry);
                    end;
                }
                field("Debit Amount";Rec."Debit Amount")
                {
                }
                field("Credit Amount";Rec."Credit Amount")
                {
                }
                //todo field(CurrentBill;Rec.CurrentBill)
                // {
                //     Caption = 'Current Bill';
                //     Editable = false;
                // }
                field("Fees Type";Rec."Fees Type")
                {
                }
                field("Government Sponsered?";Rec."Government Sponsored?")
                {
                    Editable = false;
                }
                field("Helb Number";Rec."Helb Number")
                {
                }
                field("Lock Online Application";Rec."Lock Online Application")
                {
                }
                field("Lock Supp Registration";Rec."Lock Supp Registration")
                {
                }
                field("Bill-to Customer No.";Rec."Bill-to Customer No.")
                {
                }
                field(Password;Rec.Password)
                {
                    ExtendedDatatype = Masked;
                }
                field("E-Mail";Rec."E-Mail")
                {
                    Editable = true;
                }
                field(Balance;Rec.Balance)
                {
                }
                field("Programme Stage";Rec."Programme Stage")
                {
                }
                field("Student Type 2";Rec."Student Type 2")
                {
                }
                field("Disability Status";Rec."Disability Status")
                {
                }
                field("KCA Email";Rec."KCA Email")
                {
                    Editable = false;
                }
                field("Allow Print Exam Card";Rec."Allow Print Exam Card")
                {
                }
            }
            group(Communication)
            {
                Editable = GStudCardEditable;
                field(Address;Rec.Address)
                {
                }
                field("Address 2";Rec."Address 2")
                {
                }
                field("Post Code";Rec."Post Code")
                {
                }
                field(City;Rec.City)
                {
                }
                field("Phone No.";Rec."Phone No.")
                {
                }
                field("Country/Region Code";Rec."Country/Region Code")
                {
                }
            }
            part("Course Registration List";"Course Registration List")
            {
                Editable = GStudCardEditable;
                SubPageLink = "Student No."=FIELD("No.");
            }
            part("Admission Subform";"Admission Subform")
            {
                SubPageLink = "Registration No"=FIELD("No.");
            }
        }
        area(factboxes)
        {
            part("Student Picture";"Student Picture")
            {
                ApplicationArea = Basic,Suite;
                SubPageLink = "No."=FIELD("No.");
            }
            systempart(Links;Links)
            {
            }
            systempart(Notes;Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Student Course Information")
            {
                Caption = 'Student Course Information';
                action("Course Registration")
                {
                    Caption = 'Course Registration';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523027;
                   //todo RunPageLink = "Student No."=FIELD("No.");
                }
                action("Student Units")
                {
                    Caption = 'Student Units';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page 51523028;
                 //todo   RunPageLink = "Student No."=FIELD("No.");
                }
            }
            group(Functions)
            {
                action("Re-Admission")
                {
                    Caption = 'Re-Admission';
                    Image = Confirm;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to mark this students Current?',TRUE) = TRUE THEN BEGIN
                        Rec.Status:=Rec.Status::Current;
                        //"Dropped Date":=TODAY;
                        Rec.MODIFY;
                        END;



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
                        IF CONFIRM('Are you sure you want to mark this students as Deregistered?',TRUE) = TRUE THEN BEGIN
                        Rec.Status:=Rec.Status::DeRegister;
                        //"Dropped Date":=TODAY;
                       Rec.MODIFY;
                        END;
                    end;
                }
                action("Mark As Dropped")
                {
                    Caption = 'Mark As Dropped';
                    Image = Status;

                    trigger OnAction()
                    begin

                        IF CONFIRM('Are you sure you want to mark this students as an Dropped?',TRUE) = TRUE THEN BEGIN
                        Rec.Status:=Rec.Status::Dropped;
                        //"Dropped Date":=TODAY;
                        Rec.MODIFY;
                        END;
                    end;
                }
                action(Disciplinary)
                {
                    Caption = 'Disciplinary';
                    Image = Agreement;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to mark this students as Discplinary?',TRUE) = TRUE THEN BEGIN
                           Rec.Status:=Rec.Status::Discplinary;
                        //"Dropped Date":=TODAY;
                        Rec.MODIFY;
                        END;
                    end;
                }
                action("Academic Leave")
                {
                    Caption = 'Academic Leave';
                    Image = AddWatch;
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*IF CONFIRM('Are you sure you want to mark this students as Leave?',TRUE) = TRUE THEN BEGIN
                        Status:=Status::Leave;
                        //"Dropped Date":=leave;
                        MODIFY;
                        END;
                        */

                    end;
                }
                action(Discontinued)
                {
                    Caption = 'Discontinued';
                    Image = Stop;

                    trigger OnAction()
                    begin
                        IF CONFIRM('Are you sure you want to mark this students as Discontinued?',TRUE) = TRUE THEN BEGIN
                        Rec.Status:=Rec.Status::Discontinued;
                        //"Dropped Date":=TODAY;
                        Rec.MODIFY;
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
                action("StudentID Card")
                {
                    Caption = 'Student ID Card';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                      //todo  StudentIDReport: Report "51523253";
                    begin
                        //todo  RESET;
                        //  SETRANGE("No.","No.");
                        //  StudentIDReport.SETTABLEVIEW(Rec);
                        //  StudentIDReport.RUN;
                    end;
                }
            }
            group(Postings)
            {
                action(Receipts)
                {
                    Caption = 'Receipts';
                    Image = Receipt;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page 51523038;
                    RunPageLink = "Student No."=FIELD("No.");
                }
                action("Post Billing")
                {
                    Image = PostDocument;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        PostBilling();
                    end;
                }
                action("Make Payment")
                {
                    Caption = 'Make Payment';
                    Image = Payment;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                         PostBilling;
                         MakePayments;
                    end;
                }
                action("Print Statement")
                {
                    Caption = 'Print Statement';
                    Image = CustomerLedger;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    begin
                          Cust.RESET;
                          Cust.SETFILTER(Cust."No.",Rec."No.") ;
                          IF Cust.FIND('-') THEN
                          REPORT.RUN(51523060,TRUE,TRUE,Cust);
                    end;
                }
            }
            action(Comments)
            {
                Caption = 'Comments';
                Image = ViewComments;
               //todo RunObject = Page 124;
              //todo  RunPageLink = "Table Name"=CONST(Customer),
                            //todo  "No."=FIELD("No.");
            }
            action("Class Allowance Period")
            {
                Caption = 'Class Allowance Period';
                Image = Period;
                RunObject = Page "Class Allowance Period";
            }
        }
        // group(" ")
        // {
        //     separator()
        //     {
        //     }
        // }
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
                    stud.SETRANGE(stud."No.",Rec."No.");
                    IF stud.FIND('+') THEN
                    REPORT.RUN(51523253,TRUE,FALSE,stud);
                end;
            }
            action("Transfer Student Accounts 22")
            {
                Caption = 'Transfer Student Accounts 22';
                Image = TransferFunds;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    //TESTFIELD("Transfer to No.");
                    //TESTFIELD("Transfer to");
                    Rec.CALCFIELDS("Balance (LCY)");
                    IF NOT Cust.GET(Rec.SmartRead) THEN BEGIN
                    Cust.INIT;
                    Cust."No.":=Rec.SmartRead;
                    Cust.Name:=Rec.Name;
                    Cust.VALIDATE(Cust.Name);
                    Cust."Global Dimension 1 Code":=Rec."Global Dimension 1 Code";
                    Cust."Customer Posting Group":=Rec."Customer Posting Group";
                    Cust."Application Method":=Cust."Application Method"::"Apply to Oldest";
                    Cust.Status:=Cust.Status::Current;
                    Cust."Customer Type":=Cust."Customer Type"::Student;
                    Cust."Date Registered":=Rec."Date Registered";
                    Cust.INSERT(TRUE);
                    END;
                    
                    
                    
                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name",'SALES');
                    GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                    GenJnl.DELETEALL;
                    
                    
                    
                    CustL.RESET;
                    CustL.SETRANGE(CustL."Customer No.",Rec."No.");
                    IF CustL.FIND('-') THEN BEGIN
                    REPEAT
                    CustL.CALCFIELDS(CustL.Amount);
                    GenJnl.INIT;
                    GenJnl."Line No." := GenJnl."Line No." + 10000;
                    GenJnl."Posting Date":=CustL."Posting Date";
                    GenJnl."Document No.":=CustL."Document No.";
                    GenJnl.VALIDATE(GenJnl."Document No.");
                    GenJnl."Journal Template Name":='SALES';
                    GenJnl."Journal Batch Name":='STUD PAY';
                    GenJnl."Account Type":=GenJnl."Account Type"::Customer;
                    GenJnl."Account No.":=Rec."No.";
                    GenJnl.Amount:=CustL.Amount*-1;
                    GenJnl.VALIDATE(GenJnl."Account No.");
                    GenJnl.VALIDATE(GenJnl.Amount);
                    GenJnl.Description:=CustL.Description;
                    //GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::Customer;
                    //GenJnl."Bal. Account No.":="Transfer to No.";
                    GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                    /*
                    CReg.RESET;
                    CReg.SETRANGE(CReg."Student No.","No.");
                    IF CReg.FIND('+') THEN BEGIN
                    */
                    IF GenJnl.Amount<>0 THEN
                    GenJnl.INSERT;
                    
                    
                    GenJnl.INIT;
                    GenJnl."Line No." := GenJnl."Line No." + 10000;
                    GenJnl."Posting Date":=CustL."Posting Date";
                    GenJnl."Document No.":=CustL."Document No.";
                    GenJnl.VALIDATE(GenJnl."Document No.");
                    GenJnl."Journal Template Name":='SALES';
                    GenJnl."Journal Batch Name":='STUD PAY';
                    GenJnl."Account Type":=GenJnl."Account Type"::Customer;
                    GenJnl."Account No.":=Rec.SmartRead;
                    GenJnl.Amount:=CustL.Amount;
                    GenJnl.VALIDATE(GenJnl."Account No.");
                    GenJnl.VALIDATE(GenJnl.Amount);
                    GenJnl.Description:=CustL.Description;
                    //GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::Customer;
                    //GenJnl."Bal. Account No.":="Transfer to No.";
                    //GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                    //GenJnl."Shortcut Dimension 2 Code":="Transfer to";
                    //GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                    IF GenJnl.Amount<>0 THEN
                    GenJnl.INSERT;
                    
                    UNTIL CustL.NEXT=0;
                    END;
                    
                    Receipts.RESET;
                    Receipts.SETRANGE(Receipts."Student No.",Rec."No.");
                    Receipts.SETRANGE(Receipts.Reversed,FALSE);
                    IF Receipts.FIND('-') THEN BEGIN
                    REPEAT
                    Receipts."Student No.":=Rec.SmartRead;
                    Receipts.MODIFY;
                    UNTIL Receipts.NEXT=0;
                    END;
                    
                    
                    
                    //Post
                    GenJnl.RESET;
                    GenJnl.SETRANGE("Journal Template Name",'SALES');
                    GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
                    IF GenJnl.FIND('-') THEN BEGIN
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
                    END;
                    
                    
                    
                    Rec.Status:=Rec.Status::Provisional;
                    Rec.Blocked:=Rec.Blocked::All;
                    Rec.MODIFY;
                    
                    
                    
                    MESSAGE('%1','Student transferred successfully.');

                end;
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
                // RunObject = Page 39006263;
                // RunPageLink = Field4=FIELD("No.");
            }
            action("Student Units Exemptions")
            {
                Image = Reserve;
                Promoted = true;
                RunObject = Page 51523033;
                RunPageLink = "Student No."=FIELD("No.");
            }
            action("Application History")
            {
                Image = Hierarchy;
                Promoted = true;
                RunObject = Page 51523102;
                RunPageLink = "Application No."=FIELD("Application No");
            }
            action("Admission Card")
            {
                Image = Customer;
                Promoted = true;
                RunObject = Page 51523016;
                RunPageLink = "Application No."=FIELD("Application No");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CALCFIELDS("Total Billed","Total Paid");
        CurrentBill:=Rec."Total Billed"-Rec."Total Paid";


        IF UserRec.GET(USERID) THEN BEGIN
          IF UserRec."Can Edit Student Reg" THEN
          GStudCardEditable:=TRUE
          ELSE
          GStudCardEditable:=FALSE;
        END;
    end;

    trigger OnInit()
    begin
        GStudCardEditable:=FALSE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Customer Type":=Rec."Customer Type"::Student;
        Rec."Date Registered":=TODAY;
    end;

    var
        PictureExists: Boolean;
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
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
        Units3: Record "Units/Subjects";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Receipt3: Record Receipt;
        stud: Record 18;
        DeptCode: Code[20];
        LineNo: Integer;
        GrnLine: Record 81;
        UserRec: Record 91;
        GStudCardEditable: Boolean;

    procedure PostBilling()
    begin
        //BILLING
        
      Rec.TESTFIELD("Global Dimension 1 Code");
        
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;
        END;
        
        
        IF Cust.GET(Rec."No.") THEN BEGIN
        //Cust.Status:=Cust.Status::Current;
        //Cust.MODIFY;
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        GenSetUp.GET();
        
        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        
        REPEAT
        
        DueDate:=StudentCharges.Date;
        IF Sems.GET(StudentCharges.Semester) THEN BEGIN
        IF Sems.From<>0D THEN BEGIN
        IF Sems.From > DueDate THEN
        DueDate:=Sems.From;
        END;
        END;
        
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;//TODAY;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET(Rec."No.") THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":=Rec."No.";
        END;
        
        GenJnl.Amount:=StudentCharges.Amount;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=StudentCharges.Description;
        //todo GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Account Type"::"G/L Account";
        
        IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
           (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        IF CReg.FIND('-') THEN BEGIN
        IF CReg."Register for"=CReg."Register for"::Stage THEN BEGIN
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",CReg.Programme);
        Stages.SETRANGE(Stages.Code,CReg.Stage);
        IF Stages.FIND('-') THEN BEGIN
        IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units"= FALSE) THEN BEGIN
        CReg.CALCFIELDS(CReg."Units Taken");
        IF CReg. Modules <> CReg."Units Taken" THEN BEGIN
        //ERROR('Units Taken must be equal to the no of modules registered for.');
        END;
        END;
        END;
        END;
        
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                    (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        IF CReg.FIND('-') THEN BEGIN
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
        IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByStage."G/L Account";
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
        IF ExamsByUnit.GET(StudentCharges.Programme,StudentCharges.Stage,ExamsByUnit."Unit Code",StudentCharges.Semester,
        StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByUnit."G/L Account";
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                    (StudentCharges.Charge = TRUE) THEN BEGIN
        IF Charges.GET(StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        END;
        
        
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Due Date":=DueDate;
        GenJnl.VALIDATE(GenJnl."Due Date");
        GenJnl."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        DeptCode:='';
        StudentCharges.CALCFIELDS(StudentCharges.Department);
        //todoGenJnl."Department Code":=StudentCharges.Department;
        //todoGenJnl.VALIDATE(GenJnl."Department Code");
        DeptCode:=StudentCharges.Department;
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        //StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET(Rec."No.") THEN BEGIN
        CustPostGroup.GET(Cust."Customer Posting Group");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;//TODAY;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"G/L Account";
        GenJnl."Account No.":=GenSetUp."Pre-Payment Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Fee Distribution';
       //TODO GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"G/L Account";
        GenJnl."Bal. Account No.":=Stages."Distribution Account";
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        
        GenJnl."Shortcut Dimension 2 Code":=StudentCharges.Programme;
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        StudentCharges.CALCFIELDS(StudentCharges.Department);
      //TODO  GenJnl."Department Code":=DeptCode;
       //TODO GenJnl.VALIDATE(GenJnl."Department Code");
        
        //if StudentCharges."Transaction Type"=StudentCharges."Transaction Type"::Charges then
        IF GenJnl.Amount<>0 THEN
        GenJnl.INSERT;
        
        END;
        END;
        END;
        END;
        //End Distribution
        
        
        StudentCharges.Recognized:=TRUE;
        StudentCharges.MODIFY;
        UNTIL StudentCharges.NEXT = 0;
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'General');
        GenJnl.SETRANGE("Journal Batch Name",'QUEU');
        IF GenJnl.FIND('+') THEN
        LineNo:=GenJnl."Line No.";
        
        
        
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        REPEAT
        
        //BKK
        LineNo:=LineNo+1;
        GrnLine.INIT;
        GrnLine."Journal Template Name":='General';
        GrnLine."Journal Batch Name":='QUEU';
        GrnLine."Line No.":=LineNo;
        GrnLine."Account Type":=GenJnl."Account Type";
        GrnLine."Account No.":=GenJnl."Account No.";
        GrnLine."Posting Date":=GenJnl."Posting Date";
        GrnLine."Document Type":=GenJnl."Document Type";
        GrnLine."Document No.":=GenJnl."Document No.";
        GrnLine.Description:=GenJnl.Description;
        GrnLine."VAT %":=GenJnl."VAT %";
        GrnLine."Bal. Account No.":=GenJnl."Bal. Account No.";
        GrnLine."Currency Code":=GenJnl."Currency Code";
        GrnLine.Amount:=GenJnl.Amount;
        GrnLine."Debit Amount":=GenJnl."Debit Amount";
        GrnLine."Credit Amount":=GenJnl."Credit Amount";
        GrnLine."Shortcut Dimension 1 Code":=GenJnl."Shortcut Dimension 1 Code";
        GrnLine."Shortcut Dimension 2 Code":=GenJnl."Shortcut Dimension 2 Code";
        GrnLine."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type";
        GrnLine."Applies-to Doc. No.":=GenJnl."Applies-to Doc. No.";
        GrnLine."Bal. Account Type":=GenJnl."Bal. Account Type";
        //TODO GrnLine."Reg. ID":=GenJnl."Reg. ID";
        // GrnLine."Payment Mode":=GenJnl."Payment Mode";
        // GrnLine."Charge Code":=GenJnl."Charge Code";
        // GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
        // GrnLine."Journal UserID":=GenJnl."Journal UserID";
        StudentCharges.CALCFIELDS(StudentCharges.Department);
       //TODO GrnLine."Department Code":=DeptCode;
       //TODO GrnLine.VALIDATE(GrnLine."Department Code");
        GrnLine.INSERT(TRUE);
        
        
        //window.OPEN('Posting:,#1######################');
        //window.UPDATE(1,GenJnl."Line No.");
        //GLPosting.RUN(GenJnl);
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
        
        UNTIL GenJnl.NEXT = 0;
        //window.CLOSE;
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        
        
        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;
        
        END;
        
        //MESSAGE('Billing Posted successfully.');
        
        
        //BILLING
        /*
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.","No.");
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        {
        StudentPayments.INIT;
        StudentPayments."Student No.":="No.";
        StudentPayments."User ID":=USERID;
        INSERT;
        }
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.","No.");
        
        FORM.RUN(67080,StudentPayments);
        */

    end;

    procedure MakePayments()
    begin
        //BILLING
      Rec.TESTFIELD("Global Dimension 1 Code");
        
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;
        END;
        
        
        IF Cust.GET(Rec."No.") THEN BEGIN
        //Cust.Status:=Cust.Status::Current;
        //Cust.MODIFY;
        END;
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        GenSetUp.GET();
        
        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        
        REPEAT
        
        DueDate:=StudentCharges.Date;
        IF Sems.GET(StudentCharges.Semester) THEN BEGIN
        IF Sems.From<>0D THEN BEGIN
        IF Sems.From > DueDate THEN
        DueDate:=Sems.From;
        END;
        END;
        
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;//TODAY;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::Customer;
        //
        IF Cust.GET(Rec."No.") THEN BEGIN
        IF Cust."Bill-to Customer No." <> '' THEN
        GenJnl."Account No.":=Cust."Bill-to Customer No."
        ELSE
        GenJnl."Account No.":=Rec."No.";
        END;
        
        GenJnl.Amount:=StudentCharges.Amount;
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:=StudentCharges.Description;
        //TODOGenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Account Type"::"G/L Account";
        
        IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
           (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        IF CReg.FIND('-') THEN BEGIN
        IF CReg."Register for"=CReg."Register for"::Stage THEN BEGIN
        Stages.RESET;
        Stages.SETRANGE(Stages."Programme Code",CReg.Programme);
        Stages.SETRANGE(Stages.Code,CReg.Stage);
        IF Stages.FIND('-') THEN BEGIN
        IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units"= FALSE) THEN BEGIN
        CReg.CALCFIELDS(CReg."Units Taken");
        IF CReg. Modules <> CReg."Units Taken" THEN BEGIN
        //ERROR('Units Taken must be equal to the no of modules registered for.');
        END;
        END;
        END;
        END;
        
        //CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                    (StudentCharges.Charge = FALSE) THEN BEGIN
        GenJnl."Bal. Account No.":=GenSetUp."Pre-Payment Account";
        
        CReg.RESET;
        CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.",StudentCharges."Student No.");
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN BEGIN
        CReg.Posted:=TRUE;
        CReg.MODIFY;
        END;
        
        
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
        IF ExamsByStage.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Semester,StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByStage."G/L Account";
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
        IF ExamsByUnit.GET(StudentCharges.Programme,StudentCharges.Stage,ExamsByUnit."Unit Code",StudentCharges.Semester,
        StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=ExamsByUnit."G/L Account";
        
        END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                    (StudentCharges.Charge = TRUE) THEN BEGIN
        IF Charges.GET(StudentCharges.Code) THEN
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        END;
        
        
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        GenJnl."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        CReg.RESET;
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN
        GenJnl."Shortcut Dimension 2 Code":=CReg.Programme;
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        GenJnl."Due Date":=DueDate;
        GenJnl.VALIDATE(GenJnl."Due Date");
        StudentCharges.CALCFIELDS(StudentCharges.Department);
       //TODO GrnLine."Department Code":=DeptCode;
        
        GenJnl.INSERT;
        
        //Distribute Money
        IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
        Stages.TESTFIELD(Stages."Distribution Account");
        StudentCharges.TESTFIELD(StudentCharges.Distribution);
        IF Cust.GET(Rec."No.") THEN BEGIN
        CustPostGroup.GET(Cust."Customer Posting Group");
        
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;//TODAY;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"G/L Account";
        GenJnl."Account No.":=GenSetUp."Pre-Payment Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Fee Distribution';
       //todod GenJnl."Reg. ID":=StudentCharges."Reg. Transacton ID";
        GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"G/L Account";
        GenJnl."Bal. Account No.":=Stages."Distribution Account";
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        GenJnl."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
        IF Units.GET(StudentCharges.Programme,StudentCharges.Stage,StudentCharges.Unit) THEN BEGIN
        GenJnl."Shortcut Dimension 2 Code":=Units.Department;
        END;
        END;
        
        CReg.RESET;
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN
        GenJnl."Shortcut Dimension 2 Code":=CReg.Programme;
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        StudentCharges.CALCFIELDS(StudentCharges.Department);
       //TODO GrnLine."Department Code":=DeptCode;
        
        GenJnl.INSERT;
        
        END;
        END;
        END;
        END ELSE  BEGIN
        
        //Distribute Charges
        IF StudentCharges.Distribution > 0 THEN BEGIN
        StudentCharges.TESTFIELD(StudentCharges."Distribution Account");
        IF Charges.GET(StudentCharges.Code) THEN BEGIN
        Charges.TESTFIELD(Charges."G/L Account");
        GenJnl.INIT;
        GenJnl."Line No." := GenJnl."Line No." + 10000;
        GenJnl."Posting Date":=StudentCharges.Date;
        GenJnl."Document No.":=StudentCharges."Transacton ID";
        GenJnl.VALIDATE(GenJnl."Document No.");
        GenJnl."Journal Template Name":='SALES';
        GenJnl."Journal Batch Name":='STUD PAY';
        GenJnl."Account Type":=GenJnl."Account Type"::"G/L Account";
        GenJnl."Account No.":=StudentCharges."Distribution Account";
        GenJnl.Amount:=StudentCharges.Amount * (StudentCharges.Distribution/100);
        GenJnl.VALIDATE(GenJnl."Account No.");
        GenJnl.VALIDATE(GenJnl.Amount);
        GenJnl.Description:='Charges Distribution';
        GenJnl."Bal. Account Type":=GenJnl."Bal. Account Type"::"G/L Account";
        GenJnl."Bal. Account No.":=Charges."G/L Account";
        GenJnl.VALIDATE(GenJnl."Bal. Account No.");
        GenJnl."Shortcut Dimension 1 Code":=Rec."Global Dimension 1 Code";
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
        
        IF Stages.GET(StudentCharges.Programme,StudentCharges.Stage) THEN BEGIN
        Stages.TESTFIELD(Stages.Department);
        GenJnl."Shortcut Dimension 2 Code":=Stages.Department;
        END;
        
        CReg.RESET;
        CReg.SETRANGE(CReg."Reg. Transacton ID",StudentCharges."Reg. Transacton ID");
        IF CReg.FIND('-') THEN
        GenJnl."Shortcut Dimension 2 Code":=CReg.Programme;
        
        GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
        StudentCharges.CALCFIELDS(StudentCharges.Department);
       //TODO GrnLine."Department Code":=DeptCode;
        
        GenJnl.INSERT;
        
        END;
        
        //End Distribution
        END;
        END;
        
        StudentCharges.Recognized:=TRUE;
        StudentCharges.MODIFY;
        UNTIL StudentCharges.NEXT = 0;
        
        
        
        /*
        //Post
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
        MODIFY;
        END;
        */
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'General');
        GenJnl.SETRANGE("Journal Batch Name",'QUEU');
        IF GenJnl.FIND('+') THEN
        LineNo:=GenJnl."Line No.";
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        IF GenJnl.FIND('-') THEN BEGIN
        REPEAT
        
        //BKK
        LineNo:=LineNo+1;
        GrnLine.INIT;
        GrnLine."Journal Template Name":='General';
        GrnLine."Journal Batch Name":='QUEU';
        GrnLine."Line No.":=LineNo;
        GrnLine."Account Type":=GenJnl."Account Type";
        GrnLine."Account No.":=GenJnl."Account No.";
        GrnLine."Posting Date":=GenJnl."Posting Date";
        GrnLine."Document Type":=GenJnl."Document Type";
        GrnLine."Document No.":=GenJnl."Document No.";
        GrnLine.Description:=GenJnl.Description;
        GrnLine."VAT %":=GenJnl."VAT %";
        GrnLine."Bal. Account No.":=GenJnl."Bal. Account No.";
        GrnLine."Currency Code":=GenJnl."Currency Code";
        GrnLine.Amount:=GenJnl.Amount;
        GrnLine."Debit Amount":=GenJnl."Debit Amount";
        GrnLine."Credit Amount":=GenJnl."Credit Amount";
        GrnLine."Shortcut Dimension 1 Code":=GenJnl."Shortcut Dimension 1 Code";
        GrnLine."Shortcut Dimension 2 Code":=GenJnl."Shortcut Dimension 2 Code";
        GrnLine."Applies-to Doc. Type":=GenJnl."Applies-to Doc. Type";
        GrnLine."Applies-to Doc. No.":=GenJnl."Applies-to Doc. No.";
        GrnLine."Bal. Account Type":=GenJnl."Bal. Account Type";
        //TODO GrnLine."Reg. ID":=GenJnl."Reg. ID";
        //TODO GrnLine."Payment Mode":=GenJnl."Payment Mode";
        // GrnLine."Charge Code":=GenJnl."Charge Code";
        // GrnLine."Recovery Priority":=GenJnl."Recovery Priority";
        // GrnLine."Journal UserID":=GenJnl."Journal UserID";
        // GrnLine."Department Code":=DeptCode;
        GrnLine.INSERT;
        //Journal Template Name,Journal Batch Name,Line No.
        
        //window.OPEN('Posting:,#1######################');
        //window.UPDATE(1,GenJnl."Line No.");
        GLPosting.RUN(GenJnl);
        UNTIL GenJnl.NEXT = 0;
        //window.CLOSE;
        END;
        
        
        
        
        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name",'SALES');
        GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
        GenJnl.DELETEALL;
        
        
        
        Cust.Status:=Cust.Status::Current;
        Cust.MODIFY;
        
        END;
        
        
        //BILLING
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.",Rec."No.");
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        
        StudentPayments.INIT;
        StudentPayments."Student No.":=Rec."No.";
        StudentPayments."User ID":=USERID;
        StudentPayments.INSERT;
        
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.",Rec."No.");
        PAGE.RUN(51523242,StudentPayments);

    end;
}
