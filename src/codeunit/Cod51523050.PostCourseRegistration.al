

codeunit 51523050 "Post Course Registration"
{

    trigger OnRun()
    begin
    end;

    var
        GenSetup: Record "General Set-Up";
        StudentPayments: Record "Student Payments";
        StudentCharges: Record "Student Charges";
        GenJnl: Record "Gen. Journal Line";
        LineNo: Integer;
        DueDate: Date;
        sems: Record Semester;
        Creg: Record "Course Registration";
        ExamsByStage: Record Exams;
        ExamsByUnit: Record "Exams By Units";
        Charges: Record Charge;
        Stages: Record "Programme Stages";
        Units: Record "Units/Subjects";
        DeptCode: Code[20];
        Cust: Record Customer;
        CustPostGroup: Record 92;
        GrnLine: Record "Gen. Journal Line";
        StudentNo: Code[30];
        GLEntry: Record "G/L Entry";

    procedure PostStudentBilling(CustRec: Record 18)
    begin
        GenSetup.GET;
        StudentNo := CustRec."No.";

        /*StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.",CourseReg."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized,FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
        REPEAT
        IF ((StudentCharges.Programme<>'GRADUATION') {AND (NOT StudentCharges."Tuition Fee")}) THEN BEGIN
          IF Cust.GET(CourseReg."No.")  THEN BEGIN
            IF Cust."Government Sponsered?" THEN BEGIN
             IF NOT StudentCharges."Tuition Fee" AND (StudentCharges.Amount=0)THEN
                ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);
            END
            ELSE BEGIN
              IF  (StudentCharges.Amount=0)THEN
              ERROR('Student Charge %1 Cannot have 0 Amount',StudentCharges.Description);
            END
          END;
        END;
        UNTIL StudentCharges.NEXT=0;
        
        IF CONFIRM('Un-billed charges will be posted. Do you wish to continue?',TRUE) = FALSE THEN BEGIN
        EXIT;
        END;
        END;*/

        GenJnl.RESET;
        GenJnl.SETRANGE("Journal Template Name", 'SALES');
        GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
        GenJnl.DELETEALL;

        //Charge Student if not charged
        StudentCharges.RESET;
        StudentCharges.SETRANGE(StudentCharges."Student No.", CustRec."No.");
        StudentCharges.SETRANGE(StudentCharges.Recognized, FALSE);
        IF StudentCharges.FIND('-') THEN BEGIN
            REPEAT

                DeptCode := '';
                StudentCharges.CALCFIELDS(StudentCharges.Department);
                DeptCode := StudentCharges.Department;

                DueDate := StudentCharges.Date;
                IF sems.GET(StudentCharges.Semester) THEN BEGIN
                    IF sems.From <> 0D THEN BEGIN
                        IF sems.From > DueDate THEN
                            DueDate := sems.From;
                    END;
                END;


                GenJnl.INIT;
                GenJnl."Line No." := GenJnl."Line No." + 10000;
                GenJnl."Journal Template Name" := 'SALES';
                GenJnl."Journal Batch Name" := 'STUD PAY';
                GenJnl."Posting Date" := StudentCharges.Date;//TODAY;
                GenJnl.VALIDATE("Document No.", StudentCharges."Transacton ID");
                //GenJnl.VALIDATE(GenJnl."Document No.");
                GenJnl."Account Type" := GenJnl."Account Type"::Customer;
                GenJnl.VALIDATE("Account No.", CustRec."No.");
                GenJnl.VALIDATE(Amount, StudentCharges.Amount);
                //
                /*IF Cust.GET("No.") THEN BEGIN
                IF Cust."Bill-to Customer No." <> '' THEN
                GenJnl."Account No.":=Cust."Bill-to Customer No."
                ELSE
                GenJnl."Account No.":="No.";
                END;*/

                //GenJnl.VALIDATE(GenJnl."Account No.");
                //GenJnl.VALIDATE(GenJnl.Amount);
                GenJnl.Description := StudentCharges.Description;
                //GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";//TODO
                GenJnl."Bal. Account Type" := GenJnl."Account Type"::"G/L Account";

                IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Stage Fees") AND
                   (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetup."Pre-Payment Account";

                    /*CReg.RESET;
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
                    END;*/ // Not Required

                END ELSE IF (StudentCharges."Transaction Type" = StudentCharges."Transaction Type"::"Unit Fees") AND
                            (StudentCharges.Charge = FALSE) THEN BEGIN
                    GenJnl."Bal. Account No." := GenSetup."Pre-Payment Account";

                    Creg.RESET;
                    Creg.SETCURRENTKEY(Creg."Reg. Transacton ID");
                    Creg.SETRANGE(Creg."Reg. Transacton ID", StudentCharges."Reg. Transacton ID");
                    Creg.SETRANGE(Creg."Student No.", StudentCharges."Student No.");
                    IF Creg.FIND('-') THEN BEGIN
                        Creg.Posted := TRUE;
                        Creg.MODIFY;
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
                GenJnl."Shortcut Dimension 1 Code" := CustRec."Global Dimension 1 Code";
                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                //GenJnl."Department Code" := StudentCharges.Department;
                //GenJnl.VALIDATE("Department Code", DeptCode);
                IF GenJnl.Amount <> 0 THEN
                    GenJnl.INSERT;

                //Distribute Money
                IF StudentCharges."Tuition Fee" = TRUE THEN BEGIN
                    IF Stages.GET(StudentCharges.Programme, StudentCharges.Stage) THEN BEGIN
                        IF (Stages."Distribution Full Time (%)" > 0) OR (Stages."Distribution Part Time (%)" > 0) THEN BEGIN
                            Stages.TESTFIELD(Stages."Distribution Account");
                            //StudentCharges.TESTFIELD(StudentCharges.Distribution);
                            IF Cust.GET(CustRec."No.") THEN BEGIN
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
                                GenJnl."Account No." := GenSetup."Pre-Payment Account";
                                GenJnl.Amount := StudentCharges.Amount * (StudentCharges.Distribution / 100);
                                GenJnl.VALIDATE(GenJnl."Account No.");
                                GenJnl.VALIDATE(GenJnl.Amount);
                                GenJnl.Description := 'Fee Distribution';
                                // GenJnl."Reg. ID" := StudentCharges."Reg. Transacton ID";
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
                                GenJnl."Shortcut Dimension 1 Code" := CustRec."Global Dimension 1 Code";
                                GenJnl.VALIDATE(GenJnl."Shortcut Dimension 1 Code");

                                StudentCharges.CALCFIELDS(StudentCharges.Department);
                                //GenJnl."Department Code" := DeptCode;
                                //GenJnl.VALIDATE(GenJnl."Department Code");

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


            PostGenJnl(GenJnl, StudentNo);

            GenJnl.RESET;
            GenJnl.SETRANGE("Journal Template Name", 'SALES');
            GenJnl.SETRANGE("Journal Batch Name", 'STUD PAY');
            GenJnl.DELETEALL;

            //Cust.Status:=Cust.Status::Current;
            //Cust.MODIFY;

        END;

    end;

    procedure PostGenJnl(GenJnl: Record "Gen. Journal Line"; CustNo: Code[20])
    begin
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
                // GrnLine."Department Code" := GenJnl."Department Code";
                // GrnLine.VALIDATE(GrnLine."Department Code");
                IF GrnLine.Amount <> 0 THEN
                    GrnLine.INSERT(TRUE);

            //CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJnl);

            UNTIL GenJnl.NEXT = 0;

            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJnl);

            IF StudentCharges.GET(GenJnl."Document No.", CustNo) THEN BEGIN

                GLEntry.RESET;
                GLEntry.SETRANGE(GLEntry."Document No.", StudentCharges."Transacton ID");
                GLEntry.SETRANGE(GLEntry.Reversed, FALSE);
                IF GLEntry.FINDFIRST THEN BEGIN
                    //Cust.Status := Cust.Status::Current;
                    Cust.MODIFY;
                END;

            END;

        END;
    end;
}

