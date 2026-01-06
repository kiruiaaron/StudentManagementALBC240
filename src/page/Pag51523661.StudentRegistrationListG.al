
page 51523661 "Student Registration List-G"
{
    Caption = 'All Students List';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;
    SourceTableView = WHERE("Customer Type" = CONST(Student));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                // field("ID No"; Rec."ID No")
                // {
                //     Editable = false;
                // }//todo
                field(Balance; Rec.Balance)
                {
                    Editable = false;
                }
                field("Allow Print Exam Card"; Rec."Allow Print Exam Card")
                {
                }
                // field(Status; Rec.Status)
                // {
                //     Editable = false;
                // }//todo
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Editable = false;
                }
                field("Payments By"; Rec."Payments By")
                {
                    Editable = false;
                }
                // field("Government Sponsered?"; Rec."Government Sponsered?")
                // {
                //     Editable = false;
                // }//todo
                field("Helb Number"; Rec."Helb Number")
                {
                    Editable = false;
                }
                field("Fees Type"; Rec."Fees Type")
                {
                    Editable = false;
                }
                field("Date Registered"; Rec."Date Registered")
                {
                    Editable = false;
                }
                // field("Intake Period"; Rec."Intake Period")
                // {
                //     Editable = false;
                // }//todo
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    Editable = false;
                }
                // field(Gender; Rec.Gender)
                // {
                //     Editable = false;
                // }//todo
                field("Phone No."; Rec."Phone No.")
                {
                    Editable = false;
                }
            }
            part("Course Registration List"; "Course Registration List")
            {
                Editable = false;
                SubPageLink = "Student No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part("Student Picture"; "Student Picture")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = FIELD("No.");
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
        area(processing)
        {
            action("Print Statement")
            {
                Caption = 'Print Statement';
                Image = CustomerLedger;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Cust.RESET;
                    Cust.SETFILTER(Cust."No.", Rec."No.");
                    IF Cust.FIND('-') THEN
                        REPORT.RUN(51523060, TRUE, TRUE, Cust);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IF USERID = 'KCAU\SUPPORT' THEN
            ReceiptVisible := TRUE
        ELSE
            ReceiptVisible := FALSE;
    end;

    trigger OnOpenPage()
    begin
        IF USERID = 'KCAU\SUPPORT' THEN
            ReceiptVisible := TRUE
        ELSE
            ReceiptVisible := FALSE;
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
        //TODO GLPosting: Codeunit 12;
        Receipts: Record Receipt;
        CustLedg: Record "Cust. Ledger Entry";
        DueDate: Date;
        Sems: Record Semester;
        ChangeLog: Record 405;
        CurrentBal: Decimal;
        Prog: Record Programme;
        AccPayment: Boolean;
        SettlementType: Code[20];
        CustL: Record "Cust. Ledger Entry";
        Stages3: Record "Programme Stages";
        Units3: Record "Units/Subjects";
        ExamsByStage3: Record Exams;
        ExamsByUnit3: Record "Exams By Units";
        Receipt3: Record Receipt;
        stud: Record Customer;
        DeptCode: Code[20];
        LineNo: Integer;
        GrnLine: Record "Gen. Journal Line";
        LastRegID: Code[20];
        ReceiptVisible: Boolean;
        DisabilityInfo: Record "Disability Information";
        DisabilityInfoPage: Page "Disability Information";
        NoSeriesMngt: Codeunit "No. Series";
        UserSetup: Record "User Setup";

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

    procedure PostBilling()
    begin
        //BILLING
        rEC.TESTFIELD("Global Dimension 1 Code");

        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
            REPEAT
                IF ((StudentCharges.Programme <> 'GRADUATION') /*AND (NOT StudentCharges."Tuition Fee")*/) THEN BEGIN
                    IF Cust.GET(Rec."No.") THEN BEGIN
                        /* IF Cust."Government Sponsered?" THEN BEGIN
                            IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount = 0) THEN
                                ERROR('Student Charge %1 Cannot have 0 Amount', StudentCharges.Description);
                        END
                        ELSE BEGIN
                            IF (StudentCharges.Amount = 0) THEN
                                ERROR('Student Charge %1 Cannot have 0 Amount', StudentCharges.Description);
                        END *///todo
                    END;
                END;
            UNTIL StudentCharges.NEXT = 0;

            IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?', TRUE) = FALSE THEN BEGIN
                EXIT;
            END;
        END;


        IF Cust.GET(Rec."No.") THEN BEGIN
            //Cust.Status:=Cust.Status::Current;
            //Cust.MODIFY;
        END;


        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name", 'SALES');
        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
        GenJnl.DELETEALL;

        GenSetUp.GET();

        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN

            REPEAT

                DueDate := StudentCharges.Date;
                IF Sems.GET(StudentCharges.Semester) THEN BEGIN
                    IF Sems.From <> 0D THEN BEGIN
                        IF Sems.From > DueDate THEN
                            DueDate := Sems.From;
                    END;
                END;


                GenJnl.INIT;
                GenJnl."Line No." := GenJnl."Line No." + 10000;
                GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
                GenJnl."Document No." := StudentCharges."Transacton ID";
                GenJnl.VALIDATE(GenJnl."Document No.");
                GenJnl."Journal Template Name" := 'SALES';
                GenJnl."Journal Batch Name" := 'STUD PAY';
                GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                //
                IF Cust.GET(Rec."No.") THEN BEGIN
                    IF Cust."Bill-to Customer No." <> '' THEN
                        GenJnl."Account No." := Cust."Bill-to Customer No."
                    ELSE
                        GenJnl."Account No." := Rec."No.";
                END;

                GenJnl.Amount := StudentCharges.Amount;
                GenJnl.VALIDATE(GenJnl."Account No.");
                GenJnl.VALIDATE(GenJnl.Amount);
                GenJnl.Description := StudentCharges.Description;
                //todo  GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                   (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                    CReg.RESET;
                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                    IF CReg.FIND('-') THEN BEGIN
                        IF CReg."Register for" = CReg."Register for"::Stage THEN BEGIN
                            Stages.RESET;
                            Stages.SETRANGE(Stages."Programme Code", CReg.Programme);
                            Stages.SETRANGE(Stages.Code, CReg.Stage);
                            IF Stages.FIND('-') THEN BEGIN
                                IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units" = FALSE) THEN BEGIN
                                    CReg.CALCFIELDS(CReg."Units Taken");
                                    IF CReg.Modules <> CReg."Units Taken" THEN BEGIN
                                        //ERROR('Units Taken must be equal to the no of modules registered for.');
                                    END;
                                END;
                            END;
                        END;

                        CReg.Posted := TRUE;
                        CReg.MODIFY;
                    END;


                END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                            (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                    CReg.RESET;
                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                    IF CReg.FIND('-') THEN BEGIN
                        CReg.Posted := TRUE;
                        CReg.MODIFY;
                    END;



                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                    IF ExamsByStage.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Semester, StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := ExamsByStage."G/L Account";

                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                    IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                    StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := ExamsByUnit."G/L Account";

                END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                            (StudentCharges.Charge = TRUE) THEN BEGIN
                    IF Charges.GET(StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := Charges."G/L Account";
                END;


                GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                    END;

                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                    IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                        GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                    END;
                END;

                GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                GenJnl."Due Date" := DueDate;
                GenJnl.VALIDATE(GenJnl."Due Date");
                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");
                DeptCode := '';
                StudentCharges.CALCFIELDS(StudentCharges.Department);
                // GenJnl."Department Code" := StudentCharges.Department;
                // GenJnl.VALIDATE(GenJnl."Department Code");//todo
                DeptCode := StudentCharges.Department;
                IF GenJnl.Amount <> 0 THEN
                    GenJnl.INSERT;

                //Distribute Money
                IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                            Stages.TESTFIELD(Stages."Distribution Account");
                            //StudentCharges.TESTFIELD(StudentCharges.Distribution);
                            IF Cust.GET(Rec."No.") THEN BEGIN
                                CustPostGroup.GET(Cust."Customer Posting Group");

                                GenJnl.INIT;
                                GenJnl."Line No." := GenJnl."Line No." + 10000;
                                GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
                                GenJnl."Document No." := StudentCharges."Transacton ID";
                                //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                GenJnl.VALIDATE(GenJnl."Document No.");
                                GenJnl."Journal Template Name" := 'SALES';
                                GenJnl."Journal Batch Name" := 'STUD PAY';
                                GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                GenJnl."Account No." := GenSetUp."Pre-Payment Account";
                                GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := 'Fee Distribution';
                                //todo GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                                GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                GenJnl."Bal. Account No." := Stages."Distribution Account";
                                GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                    END;

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                    IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                    END;
                                END;

                                GenJnl."Shortcut Dimension 2 Code" := StudentCharges.Programme;
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                StudentCharges.CALCFIELDS(StudentCharges.Department);
                                // GenJnl."Department Code" := DeptCode;
                                // GenJnl.VALIDATE(GenJnl."Department Code");//todo

                                //if StudentCharges."Transaction Type"=StudentCharges."Transaction Type"::Charges then
                                IF GenJnl.Amount <> 0 THEN
                                    GenJnl.INSERT;

                            END;
                        END;
                    END;
                END;
                //End Distribution


                StudentCharges.Recognized := TRUE;
                StudentCharges.MODIFY;
            UNTIL StudentCharges.NEXT = 0;

            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'General');
            GenJnl.SETRANGE("Journal Batch Name", 'QUEU');
            IF GenJnl.FIND('+') THEN
                LineNo := GenJnl."Line No.";





            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            IF GenJnl.FIND('-') THEN BEGIN
                REPEAT

                    //BKK
                    LineNo := LineNo + 1;
                    GrnLine.INIT;
                    GrnLine."Journal Template Name" := 'General';
                    GrnLine."Journal Batch Name" := 'QUEU';
                    GrnLine."Line No." := LineNo;
                    GrnLine."Account Type" := GenJnl."Account Type";
                    GrnLine."Account No." := GenJnl."Account No.";
                    GrnLine."Posting Date" := GenJnl."Posting Date";
                    GrnLine."Document Type" := GenJnl."Document Type";
                    GrnLine."Document No." := GenJnl."Document No.";
                    GrnLine.Description := GenJnl.Description;
                    GrnLine."VAT %" := GenJnl."VAT %";
                    GrnLine."Bal. Account No." := GenJnl."Bal. Account No.";
                    GrnLine."Currency Code" := GenJnl."Currency Code";
                    GrnLine.Amount := GenJnl.Amount;
                    GrnLine."Debit Amount" := GenJnl."Debit Amount";
                    GrnLine."Credit Amount" := GenJnl."Credit Amount";
                    GrnLine."Shortcut Dimension 1 Code" := GenJnl."Shortcut Dimension 1 Code";
                    GrnLine."Shortcut Dimension 2 Code" := GenJnl."Shortcut Dimension 2 Code";
                    GrnLine."Applies-to Doc. Type" := GenJnl."Applies-to Doc. Type";
                    GrnLine."Applies-to Doc. No." := GenJnl."Applies-to Doc. No.";
                    GrnLine."Bal. Account Type" := GenJnl."Bal. Account Type";
                    // GrnLine."Reg. ID" := GenJnl."Reg. ID";
                    // GrnLine."Payment Mode" := GenJnl."Payment Mode";
                    // GrnLine."Charge Code" := GenJnl."Charge Code";
                    // GrnLine."Recovery Priority" := GenJnl."Recovery Priority";
                    // GrnLine."Journal UserID" := GenJnl."Journal UserID";
                    // StudentCharges.CALCFIELDS(StudentCharges.Department);
                    // GrnLine."Department Code" := DeptCode;
                    // GrnLine.VALIDATE(GrnLine."Department Code");//todo
                    IF GrnLine.Amount <> 0 THEN
                        GrnLine.INSERT(TRUE);


                    //window.OPEN('Posting:,#1######################');
                    //window.UPDATE(1,GenJnl."Line No.");
                    //GLPosting.RUN(GenJnl);
                    CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);

                UNTIL GenJnl.NEXT = 0;
                //window.CLOSE;
            END;


            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            GenJnl.DELETEALL;



            //todo   Cust.Status := Cust.Status::Current;
            Cust.MODIFY;

        END;

        //MESSAGE('Billing Posted successfully.');


        //BILLING
        /*
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        IF StudentPayments.FIND('-') THEN
        StudentPayments.DELETEALL;
        
        {
        StudentPayments.INIT;
        StudentPayments."Student No.":="No.";
        StudentPayments."User ID":=USERID;
        INSERT;
        }
        
        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        
        FORM.RUN(67080,StudentPayments);
        */

    end;

    procedure MakePayments()
    begin
        //BILLING
        Rec.TESTFIELD("Global Dimension 1 Code");

        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
            IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?', TRUE) = FALSE THEN BEGIN
                EXIT;
            END;
        END;


        IF Cust.GET(Rec."No.") THEN BEGIN
            //Cust.Status:=Cust.Status::Current;
            //Cust.MODIFY;
        END;


        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name", 'SALES');
        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
        GenJnl.DELETEALL;

        GenSetUp.GET();

        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.", Rec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN

            REPEAT

                DueDate := StudentCharges.Date;
                IF Sems.GET(StudentCharges.Semester) THEN BEGIN
                    IF Sems.From <> 0D THEN BEGIN
                        IF Sems.From > DueDate THEN
                            DueDate := Sems.From;
                    END;
                END;


                GenJnl.INIT;
                GenJnl."Line No." := GenJnl."Line No." + 10000;
                GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
                GenJnl."Document No." := StudentCharges."Transacton ID";
                GenJnl.VALIDATE(GenJnl."Document No.");
                GenJnl."Journal Template Name" := 'SALES';
                GenJnl."Journal Batch Name" := 'STUD PAY';
                GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                //
                IF Cust.GET(Rec."No.") THEN BEGIN
                    IF Cust."Bill-to Customer No." <> '' THEN
                        GenJnl."Account No." := Cust."Bill-to Customer No."
                    ELSE
                        GenJnl."Account No." := Rec."No.";
                END;

                GenJnl.Amount := StudentCharges.Amount;
                GenJnl.VALIDATE(GenJnl."Account No.");
                GenJnl.VALIDATE(GenJnl.Amount);
                GenJnl.Description := StudentCharges.Description;
                //todo    GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                   (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                    CReg.RESET;
                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                    IF CReg.FIND('-') THEN BEGIN
                        IF CReg."Register for" = CReg."Register for"::Stage THEN BEGIN
                            Stages.RESET;
                            Stages.SETRANGE(Stages."Programme Code", CReg.Programme);
                            Stages.SETRANGE(Stages.Code, CReg.Stage);
                            IF Stages.FIND('-') THEN BEGIN
                                IF (Stages."Modules Registration" = TRUE) AND (Stages."Ignore No. Of Units" = FALSE) THEN BEGIN
                                    CReg.CALCFIELDS(CReg."Units Taken");
                                    IF CReg.Modules <> CReg."Units Taken" THEN BEGIN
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
                    GenJnl."Bal. Account No." := GenSetUp."Pre-Payment Account";

                    CReg.RESET;
                    CReg.SETCURRENTKEY(CReg."Reg. Transacton ID");
                    CReg.SETRANGE(CReg."Student No.", StudentCharges."Student No.");
                    CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                    IF CReg.FIND('-') THEN BEGIN
                        CReg.Posted := TRUE;
                        CReg.MODIFY;
                    END;



                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Exam Fees" THEN BEGIN
                    IF ExamsByStage.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Semester, StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := ExamsByStage."G/L Account";

                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Exam Fees" THEN BEGIN
                    IF ExamsByUnit.GET(StudentCharges.Programme, StudentCharges.Stage, ExamsByUnit."Unit Code", StudentCharges.Semester,
                    StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := ExamsByUnit."G/L Account";

                END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::Charges) OR
                            (StudentCharges.Charge = TRUE) THEN BEGIN
                    IF Charges.GET(StudentCharges.Code) THEN
                        GenJnl."Bal. Account No." := Charges."G/L Account";
                END;


                GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                    END;

                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                    IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                        GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                    END;
                END;
                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                CReg.RESET;
                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                IF CReg.FIND('-') THEN
                    GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                GenJnl."Due Date" := DueDate;
                GenJnl.VALIDATE(GenJnl."Due Date");
                StudentCharges.CALCFIELDS(StudentCharges.Department);
                //todo GenJnl."Department Code" := DeptCode; //JK
                IF GenJnl.Amount <> 0 THEN
                    GenJnl.INSERT;

                //Distribute Money
                IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                            Stages.TESTFIELD(Stages."Distribution Account");
                            StudentCharges.TESTFIELD(StudentCharges.Distribution);
                            IF Cust.GET(Rec."No.") THEN BEGIN
                                CustPostGroup.GET(Cust."Customer Posting Group");

                                GenJnl.INIT;
                                GenJnl."Line No." := GenJnl."Line No." + 10000;
                                GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
                                GenJnl."Document No." := StudentCharges."Transacton ID";
                                //GenJnl."Document Type":=GenJnl."Document Type"::Payment;
                                GenJnl.VALIDATE(GenJnl."Document No.");
                                GenJnl."Journal Template Name" := 'SALES';
                                GenJnl."Journal Batch Name" := 'STUD PAY';
                                GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                                GenJnl."Account No." := GenSetUp."Pre-Payment Account";
                                GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := 'Fee Distribution';
                                //todo GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
                                GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                                GenJnl."Bal. Account No." := Stages."Distribution Account";
                                GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                                GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees" THEN BEGIN
                                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                                    END;

                                END ELSE IF StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees" THEN BEGIN
                                    IF Units.GET(StudentCharges.Programme, StudentCharges.Stage, StudentCharges.Unit) THEN BEGIN
                                        GenJnl."Shortcut Dimension 2 Code" := Units.Department;
                                    END;
                                END;

                                CReg.RESET;
                                CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                                IF CReg.FIND('-') THEN
                                    GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                                StudentCharges.CALCFIELDS(StudentCharges.Department);
                                //todo GenJnl."Department Code" := DeptCode; //JK
                                IF GenJnl.Amount <> 0 THEN
                                    GenJnl.INSERT;

                            END;
                        END;
                    END;
                END ELSE BEGIN

                    //Distribute Charges
                    IF StudentCharges.Distribution > 0 THEN BEGIN
                        StudentCharges.TESTFIELD(StudentCharges."Distribution Account");
                        IF Charges.GET(StudentCharges.Code) THEN BEGIN
                            Charges.TESTFIELD(Charges."G/L Account");
                            GenJnl.INIT;
                            GenJnl."Line No." := GenJnl."Line No." + 10000;
                            GenJnl."Posting Date" := StudentCharges.Date;
                            GenJnl."Document No." := StudentCharges."Transacton ID";
                            GenJnl.VALIDATE(GenJnl."Document No.");
                            GenJnl."Journal Template Name" := 'SALES';
                            GenJnl."Journal Batch Name" := 'STUD PAY';
                            GenJnl."Account Type" := GenJnl."Account Type"::"G/L Account";
                            GenJnl."Account No." := StudentCharges."Distribution Account";
                            GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                            GenJnl.VALIDATE(GenJnl."Account No.");
                            GenJnl.VALIDATE(GenJnl.Amount);
                            GenJnl.Description := 'Charges Distribution';
                            GenJnl."Bal. Account Type" := GenJnl."Bal. Account Type"::"G/L Account";
                            GenJnl."Bal. Account No." := Charges."G/L Account";
                            GenJnl.VALIDATE(GenJnl."Bal. Account No.");
                            GenJnl."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                            IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                                Stages.TESTFIELD(Stages.Department);
                                GenJnl."Shortcut Dimension 2 Code" := Stages.Department;
                            END;

                            CReg.RESET;
                            CReg.SETRANGE(CReg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                            IF CReg.FIND('-') THEN
                                GenJnl."Shortcut Dimension 2 Code" := CReg.Programme;

                            GenJnl.VALIDATE(GenJnl."Shortcut Dimension 2 Code");
                            StudentCharges.CALCFIELDS(StudentCharges.Department);
                            //todo    GenJnl."Department Code" := DeptCode; //JK
                            IF GenJnl.Amount <> 0 THEN
                                GenJnl.INSERT;

                        END;

                        //End Distribution
                    END;
                END;

                StudentCharges.Recognized := TRUE;
                StudentCharges.MODIFY;
            UNTIL StudentCharges.NEXT = 0;



            /*
            //Post
            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name",'SALES');
            GenJnl.SETRANGE("Journal Batch Name",'STUD PAY');
            IF GenJnl.FIND('-') THEN BEGIN
            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);
           Rec.MODIFY;
            END;
            */
            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'General');
            GenJnl.SETRANGE("Journal Batch Name", 'QUEU');
            IF GenJnl.FIND('+') THEN
                LineNo := GenJnl."Line No.";


            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            IF GenJnl.FIND('-') THEN BEGIN
                REPEAT

                    //BKK
                    LineNo := LineNo + 1;
                    GrnLine.INIT;
                    GrnLine."Journal Template Name" := 'General';
                    GrnLine."Journal Batch Name" := 'QUEU';
                    GrnLine."Line No." := LineNo;
                    GrnLine."Account Type" := GenJnl."Account Type";
                    GrnLine."Account No." := GenJnl."Account No.";
                    GrnLine."Posting Date" := GenJnl."Posting Date";
                    GrnLine."Document Type" := GenJnl."Document Type";
                    GrnLine."Document No." := GenJnl."Document No.";
                    GrnLine.Description := GenJnl.Description;
                    GrnLine."VAT %" := GenJnl."VAT %";
                    GrnLine."Bal. Account No." := GenJnl."Bal. Account No.";
                    GrnLine."Currency Code" := GenJnl."Currency Code";
                    GrnLine.Amount := GenJnl.Amount;
                    GrnLine."Debit Amount" := GenJnl."Debit Amount";
                    GrnLine."Credit Amount" := GenJnl."Credit Amount";
                    GrnLine."Shortcut Dimension 1 Code" := GenJnl."Shortcut Dimension 1 Code";
                    GrnLine."Shortcut Dimension 2 Code" := GenJnl."Shortcut Dimension 2 Code";
                    GrnLine."Applies-to Doc. Type" := GenJnl."Applies-to Doc. Type";
                    GrnLine."Applies-to Doc. No." := GenJnl."Applies-to Doc. No.";
                    GrnLine."Bal. Account Type" := GenJnl."Bal. Account Type";
                    // GrnLine."Reg. ID" := GenJnl."Reg. ID";
                    // GrnLine."Payment Mode" := GenJnl."Payment Mode";
                    // GrnLine."Charge Code" := GenJnl."Charge Code";
                    // GrnLine."Recovery Priority" := GenJnl."Recovery Priority";
                    // GrnLine."Journal UserID" := GenJnl."Journal UserID";
                    // GrnLine."Department Code" := DeptCode;//todo
                    IF GrnLine.Amount <> 0 THEN
                        GrnLine.INSERT;
                //Journal Template Name,Journal Batch Name,Line No.

                //window.OPEN('Posting:,#1######################');
                //window.UPDATE(1,GenJnl."Line No.");
                //TODO GLPosting.RUN(GenJnl);
                UNTIL GenJnl.NEXT = 0;
                //window.CLOSE;
            END;




            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            GenJnl.DELETEALL;



            //todo  Cust.Status := Cust.Status::Current;
            Cust.MODIFY;

        END;


        //BILLING

        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        IF StudentPayments.FIND('-') THEN
            StudentPayments.DELETEALL;


        StudentPayments.INIT;
        StudentPayments."Student No." := Rec."No.";
        StudentPayments."User ID" := USERID;
        StudentPayments.INSERT;


        StudentPayments.RESET;
        StudentPayments.SETRANGE(StudentPayments."Student No.", Rec."No.");
        PAGE.RUN(51523242, StudentPayments);

    end;
}

